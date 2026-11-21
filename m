From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: fix missing web device_page
Date: Sat, 21 Nov 2026 14:53:24 +0000
Message-ID: <588571.rc4653249716@nixpkgs.nixlore.dev>
In-Reply-To: <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
References: <588571@nixpkgs.nixlore.dev> <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588571#discussion_r4653249716
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -232,8 +236,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +      sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";
> +
> +      buildPhase = ''
> +        pnpm run build
> +      '';
> +
> +      installPhase = ''

Can you add `runHook preInstall` and `runHook postInstall`
