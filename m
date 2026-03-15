From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.3.13 -> 1.3.24
Date: Sun, 15 Mar 2026 20:38:51 +0000
Message-ID: <495113.rc2937319639@nixpkgs.nixlore.dev>
In-Reply-To: <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev> <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113#discussion_r2937319639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -106,12 +106,74 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    extraArgs = [
> -      "--version-regex"
> -      "photos-v(.*)"
> -    ];
> -  };
> +  passthru.updateScript = writeScript "update-ente-web" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p nix coreutils nix-update gnugrep gnused curl

```suggestion
    #!nix-shell -i bash -p coreutils nix-update gnugrep gnused curl
```
to open a nix-shell we need nix and we don't need to potential to redownload it.
