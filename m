From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] brioche: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 13:48:18 +0000
Message-ID: <541172.rc3595999947@nixpkgs.nixlore.dev>
In-Reply-To: <541172.patch.9cd3c35b248f@nixpkgs.nixlore.dev>
References: <541172@nixpkgs.nixlore.dev> <541172.patch.9cd3c35b248f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541172#discussion_r3595999947
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
> @@ -64,5 +64,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      maintainers = with lib.maintainers; [ GaetanLepage ];
>      mainProgram = "brioche";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

```suggestion
  badPlatforms = lib.platforms.riscv;
```
Would this work?
