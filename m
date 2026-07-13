From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.31.0 -> 1.46.0
Date: Mon, 13 Jul 2026 20:15:51 +0000
Message-ID: <541583.rc3573840269@nixpkgs.nixlore.dev>
In-Reply-To: <541583.patch.fa5a848cf648@nixpkgs.nixlore.dev>
References: <541583@nixpkgs.nixlore.dev> <541583.patch.fa5a848cf648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541583#discussion_r3573840269
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -39,59 +57,71 @@ buildGoModule (finalAttrs: {
> [...]
> -          gnused
> -          gawk
> -        ]
> -      }
> -    makeWrapper $out/libexec/mole/mo $out/bin/mo \
> +    mkdir -p $out/libexec/mole/nix-bin
> +    ln -s ${lib.getExe' coreutils "timeout"} $out/libexec/mole/nix-bin/timeout
> +

The wrapper blocks `mo update`/`mo remove`, but upstream’s interactive menu can still run `update_mole` via the `U` key path when an update message is present. This undermines the goal of preventing self-update for Nix installs; consider patching the installed `mole` script to never enable the update UI.
