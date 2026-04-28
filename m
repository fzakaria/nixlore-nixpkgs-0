From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Tue, 28 Apr 2026 23:09:59 +0000
Message-ID: <511735.rc3157748815@nixpkgs.nixlore.dev>
In-Reply-To: <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3157748815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -177,11 +164,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = ./update/update.sh;
>  
>    meta = {
>      description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
> -    homepage = "https://github.com/block/goose";
> +    homepage = "https://github.com/aaif-goose/goose";
> +    changelog = "https://github.com/aaif-goose/goose/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/aaif-goose/goose/releases/tag/${finalAttrs.src.tag}";
```
