From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trgui-ng: fix build on darwin
Date: Fri, 23 Oct 2026 19:13:15 +0000
Message-ID: <575722.rc4363328390@nixpkgs.nixlore.dev>
In-Reply-To: <575722.rc4308622468@nixpkgs.nixlore.dev>
References: <575722@nixpkgs.nixlore.dev> <575722.rc4308622468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722#discussion_r4363328390
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
> @@ -76,6 +76,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      cargo-tauri.hook
>      pkg-config
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # rodio -> cpal -> coreaudio-sys runs bindgen, which needs libclang

Fixed.
