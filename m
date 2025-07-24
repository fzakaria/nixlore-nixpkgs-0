From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-lsp: 1.2.5 -> 2.0.1
Date: Thu, 24 Jul 2025 14:05:34 +0000
Message-ID: <428026.rc2228627102@nixpkgs.nixlore.dev>
In-Reply-To: <428026.patch.90eb73217a06@nixpkgs.nixlore.dev>
References: <428026@nixpkgs.nixlore.dev> <428026.patch.90eb73217a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428026#discussion_r2228627102
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-lsp/package.nix b/pkgs/by-name/op/openscad-lsp/package.nix
> @@ -2,30 +2,39 @@
> [...]
> -  doCheck = false;
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {
>      description = "LSP (Language Server Protocol) server for OpenSCAD";
>      mainProgram = "openscad-lsp";
>      homepage = "https://github.com/Leathong/openscad-LSP";
> +    changelog = "https://github.com/Leathong/openscad-LSP/releases/tag/v${finalAttrs.version}";

Maybe also:

```suggestion
    changelog = "https://github.com/Leathong/openscad-LSP/releases/tag/${finalAttrs.src.tag}";
```
