From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: fix NVIDIA issue by disabling explicit sync
Date: Mon, 06 Apr 2026 00:25:04 +0000
Message-ID: <506657.rc3037543320@nixpkgs.nixlore.dev>
In-Reply-To: <506657.patch.90f8af0c4f9e@nixpkgs.nixlore.dev>
References: <506657@nixpkgs.nixlore.dev> <506657.patch.90f8af0c4f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506657#discussion_r3037543320
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -138,13 +138,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        popd
>      '';
>  
> -  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    wrapProgram $out/bin/yaak-app \
> -      --inherit-argv0 \
> -      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1 \
> -      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 1

Is this for the same resson?
