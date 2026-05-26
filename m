From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: use structuredAttrs instead of passAsFile for makeUnit
Date: Tue, 26 May 2026 11:32:16 +0000
Message-ID: <498934.rc3303397671@nixpkgs.nixlore.dev>
In-Reply-To: <498934.rc3299764015@nixpkgs.nixlore.dev>
References: <498934@nixpkgs.nixlore.dev> <498934.rc3299764015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498934#discussion_r3303397671
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -76,16 +76,13 @@ rec {
> [...]
>          ''
>            name=${shellEscape name}
>            mkdir -p "$out/$(dirname -- "$name")"
> -          mv "$textPath" "$out/$name"
> +          printf "%s" "$text" > "$out/$name"
>          ''
>      else
>        pkgs.runCommand "unit-${mkPathSafeName name}-disabled"

The else branch works either way and since I still envision a world where structuredAttrs will actually be the default at some point, I prefer not to force `__structuredAttrs = true;` everwhere since it would have to be cleaned up again at a later date. Although it would help with rebuilds / making hydra use structuredAttrs in as many places as possible already.
