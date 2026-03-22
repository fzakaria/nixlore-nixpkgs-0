From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: use structuredAttrs instead of passAsFile for makeUnit
Date: Sun, 22 Mar 2026 12:21:03 +0000
Message-ID: <498934.rc2971459780@nixpkgs.nixlore.dev>
In-Reply-To: <498934.rc2935529104@nixpkgs.nixlore.dev>
References: <498934@nixpkgs.nixlore.dev> <498934.rc2935529104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498934#discussion_r2971459780
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -76,16 +76,13 @@ rec {
> [...]
> +          __structuredAttrs = true;
>          }
>          ''
>            name=${shellEscape name}
>            mkdir -p "$out/$(dirname -- "$name")"
> -          mv "$textPath" "$out/$name"
> +          # unit.text can be null.
> +          echo -n "${unit.text or ""}" > "$out/$name"

You were right. I changed the implementation now though to avoid bloating the intermediate `runCommand` script.
