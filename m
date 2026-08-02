From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerospace: refactor to use finalAttrs
Date: Sun, 02 Aug 2026 21:16:29 +0000
Message-ID: <548481.rc3700317504@nixpkgs.nixlore.dev>
In-Reply-To: <548481.patch.f16ec72dcc4f@nixpkgs.nixlore.dev>
References: <548481@nixpkgs.nixlore.dev> <548481.patch.f16ec72dcc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548481#discussion_r3700317504
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -6,18 +6,18 @@
> [...]
> -  inherit version;
> +  __structuredAttrs = true;
> +  strictDeps = true;
>  
>    src = fetchzip {
> -    url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
> +    url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
>      sha256 = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";

```suggestion
    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
```
