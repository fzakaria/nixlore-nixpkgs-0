From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viceroy: fix build and use system zstd
Date: Tue, 20 Oct 2026 18:16:27 +0000
Message-ID: <576484.rc4328576666@nixpkgs.nixlore.dev>
In-Reply-To: <576484.patch.eb529f5627d6@nixpkgs.nixlore.dev>
References: <576484@nixpkgs.nixlore.dev> <576484.patch.eb529f5627d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576484#discussion_r4328576666
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
> @@ -19,6 +21,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-dkoKFEeM6DI6Iaypgexa18YjoLySnIX1YfUItySx1Q0=";
>  
> +  postPatch = ''
> +    substituteInPlace src/lib.rs \
> +      --replace-fail '#![cfg_attr(not(debug_assertions), deny(warnings))]' ""
> +  '';

It's fine for unblocking. Do we have a better way to fix this?
