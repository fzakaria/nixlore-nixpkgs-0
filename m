From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 22:31:43 +0000
Message-ID: <512912.r4173407708@nixpkgs.nixlore.dev>
In-Reply-To: <512912@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#pullrequestreview-4173407708
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I looked over it in more detail now, and have for the first time actually attempted to comprehend the mess that is the interlocking system of Ceph systemd units.

Minor disclaimer: I haven't actually tested any of this, but as long as the CI (or anyone else, potentially myself at a later time) can confirm that the tests actually pass, that's fine. It is just a test after all.

With that said, this is a general LGTM from my side.

What I did find are some minor points that we do not need to address in this test, so most of the review comments can probably just be resolved as "good to know", unless you happen to think that what I bring up is worth integrating into the tests (so it can be moved to the NixOS module at a later date).

in-depth explanation of my general idea
If my hunches are correct we can take virtually all string interpolations out of the unit definitions, and instead put them solely into the unit dependencies, meaning we can get away with some minor *static* changes to the units, and then handle the entire system simply by setting the dependencies up, without having to create any actual unit files to make the system work.

Imagine basically the entire configuration for two Ceph OSDs to boil down to:
```nix
{
  systemd.services = {
    "ceph-osd@1" = lib.genAttrs [ "after" "wants" ] (lib.const [ "ceph-volume@1-89df5181-2c1e-4a51-bc7d-5c36fc306194.service" ]);
    "ceph-osd@2" = lib.genAttrs [ "after" "wants" ] (lib.const [ "ceph-volume@2-b071208a-b71e-40e4-a2b0-2a4cdee9d462.service" ]);
  };

  systemd.targets.ceph-osd = lib.genAttrs [ "after" "wants" ] (lib.const (lib.map (i: "ceph-osd@${builtins.toString i}.service") [ 1 2 ]));
}
```
unrolled version of the above
Having to set both *after* and *wants* as well as the `.service` suffix eats a good chunk of line length, so this is the full version (after what the NixOS module would use for generating similar to the above):
```nix
{
  systemd = {
    services = {
      "ceph-osd@1" = {
        after = [ "ceph-volume@1-89df5181-2c1e-4a51-bc7d-5c36fc306194.service" ];
        wants = [ "ceph-volume@1-89df5181-2c1e-4a51-bc7d-5c36fc306194.service" ];
      };
      "ceph-osd@2" = {
        after = [ "ceph-volume@2-b071208a-b71e-40e4-a2b0-2a4cdee9d462.service" ];
        wants = [ "ceph-volume@2-b071208a-b71e-40e4-a2b0-2a4cdee9d462.service" ];
      };
    };
    targets = {
      ceph-osd = {
        after = [
          "ceph-osd@1.service"
          "ceph-osd@2.service"
        ];
        wants = [
          "ceph-osd@1.service"
          "ceph-osd@2.service"
        ];
      };
    };
  };
}
```
This would make the entire configuration on the NixOS module side very manageable, while also coupling us tightly to upstream best practices (with both up- and downsides of course).

This makes overriding very simple for the user since we aren't setting a lot of configs to begin with, so any special configuration would not need to undo a lot of configuration.

I hope any of the ideas I'm bringing forward right now are expressed in a way that someone else understands what I mean by that, and why I think it's a good idea.
However please feel free to disagree with me, because I'm pretty sure I missed something, and I'm only instinctively trying to move the configuration into the dependency tree (rather than the unit files themselves), so there may well be lots of good reasons not to do that.
