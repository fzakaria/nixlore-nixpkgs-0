From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: fix missing web device_page
Date: Sat, 21 Nov 2026 14:55:55 +0000
Message-ID: <588571.rc4653259830@nixpkgs.nixlore.dev>
In-Reply-To: <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
References: <588571@nixpkgs.nixlore.dev> <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588571#discussion_r4653259830
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -232,8 +236,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        pnpm_10
> +        pnpmConfigHook
> +      ];
> +
> +      pnpmDeps = fetchPnpmDeps {
> +        inherit (finalAttrs') pname version src;
> +        pnpm = pnpm_10;
> +        sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";

```suggestion
        inherit (finalAttrs') pname version src sourceRoot;
        pnpm = pnpm_10;
```
