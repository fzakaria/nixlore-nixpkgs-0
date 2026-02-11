From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Wed, 11 Feb 2026 13:59:06 +0000
Message-ID: <488867.c3884612016@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3884612016
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, I don't really have a strong preference here, both options work for me.

On another level, after having slept on this, my main concern would mostly be that all this PR does is introduce some extra boilerplate. I don't think there's very many packages that there's an actual benefit to ignore.

And so this could probably be dropped in favour of:

```
          pkgs.buildEnv {
            name = "system_fish-completions";
            ignoreCollisions = true;
            paths = map generateCompletions (
              lib.subtractLists
                (lib.optional config.documentation.nixos.enable config.system.build.manual.nixos-configuration-reference-manpage)
                (cfge.systemPackages ++ cfg.extraCompletionPackages)
            );
```
