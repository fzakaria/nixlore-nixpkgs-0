From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Tue, 16 Dec 2025 03:55:44 +0000
Message-ID: <469914.rc2621666273@nixpkgs.nixlore.dev>
In-Reply-To: <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2621666273
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
> +    homepage = "https://github.com/ink0rr/rgl";
> +    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];
> +    mainProgram = "rgl";

setting `meta.platforms` explicitly is always good practice to prevent potential scenarios where hydra or other users may try to build for unsupported systems and afaik `rustPlatform.buildRustPackage` does not set that automatically

```suggestion
    mainProgram = "rgl";
    platforms = lib.platforms.unix;
```
