From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix build with sys lib, modernize
Date: Sun, 08 Nov 2026 14:20:20 +0000
Message-ID: <584958.rc4506531145@nixpkgs.nixlore.dev>
In-Reply-To: <584958.patch.a016a9fe5715@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev> <584958.patch.a016a9fe5715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958#discussion_r4506531145
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-make/package.nix b/pkgs/by-name/fz/fzf-make/package.nix
> @@ -36,9 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
>    meta = {
>      description = "Fuzzy finder for Makefile";
> -    inherit (finalAttrs.src.meta) homepage;
> +    homepage = "https://github.com/kyu08/fzf-make";
>      changelog = "https://github.com/kyu08/fzf-make/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/kyu08/fzf-make/releases/tag/${finalAttrs.src.tag}";
```
