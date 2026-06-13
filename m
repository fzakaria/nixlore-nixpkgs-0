From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pyxdg: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests, adopt
Date: Sat, 13 Jun 2026 17:06:10 +0000
Message-ID: <529901.rc3408296413@nixpkgs.nixlore.dev>
In-Reply-To: <529901.patch.6e4274b2d5a8@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev> <529901.patch.6e4274b2d5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901#discussion_r3408296413
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -2,30 +2,70 @@
> [...]
>  
> -  # Tests failed (errors=4, failures=4) on NixOS
> -  doCheck = false;
> +  patches = [
> +    (fetchpatch2 {
> +      name = "python314-ast.diff";
> +      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/9291d419017263c922869d79ac1fe8d423e5f929.diff";
> +      sha256 = "sha256-sFChDLwBvJWkZES7mZszVChmwCuc9+oAi9fMUcwF298=";

```suggestion
      hash = "sha256-sFChDLwBvJWkZES7mZszVChmwCuc9+oAi9fMUcwF298=";
```
