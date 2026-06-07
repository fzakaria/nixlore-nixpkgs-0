From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Sun, 07 Jun 2026 15:39:11 +0000
Message-ID: <527053.rc3369616757@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3369616757
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -66,15 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      ./update.sh
> -      version
> -    ]
> -    ++ lib.concatMap (system: [
> -      system
> -      sourceData.${system}.url
> -    ]) (lib.attrNames sourceData);
> +    inherit wholeVersion; # for the updateScript

```suggestion
    inherit sourceData wholeVersion; # for the updateScript
```
