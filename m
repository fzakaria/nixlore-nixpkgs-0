From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty{,-graphics}: migrate override to by-name, use strictDeps and structuredAttrs, fix failing darwin test
Date: Thu, 29 Oct 2026 11:42:40 +0000
Message-ID: <580264.rc4411877368@nixpkgs.nixlore.dev>
In-Reply-To: <580264.patch.ccb80d7b4b3c@nixpkgs.nixlore.dev>
References: <580264@nixpkgs.nixlore.dev> <580264.patch.ccb80d7b4b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580264#discussion_r4411877368
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -51,6 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "alacritty${lib.optionalString withGraphics "-graphics"}";
>    version = "0.17.0";
>  
> +  strictDeps = true;

`buildRustPackage` always enables `strictDeps`, this is unnecessary.
