From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: remove nim1 EOL
Date: Wed, 12 Nov 2025 14:51:43 +0000
Message-ID: <460946.rc2518622495@nixpkgs.nixlore.dev>
In-Reply-To: <460946.patch.dfbe568454e9@nixpkgs.nixlore.dev>
References: <460946@nixpkgs.nixlore.dev> <460946.patch.dfbe568454e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460946#discussion_r2518622495
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix
> @@ -13,15 +13,19 @@ nim-unwrapped-2_2.overrideAttrs (
> [...]
> -      ) (nim-unwrapped-1.patches ++ nim-unwrapped-2_2.patches)
> +      builtins.filter
> +        (
> +          p:
> +          builtins.elem (baseNameOf p) [
> +            "NIM_CONFIG_DIR.patch"
> +            "nixbuild.patch"
> +            "extra-mangling.patch"

Please preserve the comment so we know why this patch is needed:

```
# Mangle store paths of modules to prevent runtime dependence.
```
