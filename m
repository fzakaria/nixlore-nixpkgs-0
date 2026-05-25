From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: use structuredAttrs instead of passAsFile for makeUnit
Date: Mon, 25 May 2026 19:58:01 +0000
Message-ID: <498934.rc3299764015@nixpkgs.nixlore.dev>
In-Reply-To: <498934.patch.fc513d020b35@nixpkgs.nixlore.dev>
References: <498934@nixpkgs.nixlore.dev> <498934.patch.fc513d020b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498934#discussion_r3299764015
X-GitHub-Login: MattSturgeon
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

Any reason not to add `__structuredAttrs` to the else-branch too?
