From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Fri, 13 Feb 2026 06:36:37 +0000
Message-ID: <461327.c3895181761@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3895181761
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@okkdev at this stage of the PR I'm not sure I'd bother re-implementing it myself.

The dbus rule implementation already committed is sound, so I would recommend you add this PR merge ref to your flake inputs like so: https://github.com/whitestrake/nixos/blob/9aa61c38b5ffcb3d0d7eb647a24bf06dec0e092f/flake.nix#L39-L41

Then in your Beszel agent configuration, unload the nixpkgs module definition and import the definition from the PR input: https://github.com/whitestrake/nixos/blob/9aa61c38b5ffcb3d0d7eb647a24bf06dec0e092f/extra/beszel.nix

And then configure it how you intend to once this PR is merged.

I can confirm this method is working for me, with systemd services being pulled in and updated in the Beszel hub dashboard. Looks good to me!
