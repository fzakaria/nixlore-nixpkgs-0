From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trgui-ng: fix build on darwin
Date: Sun, 18 Oct 2026 20:33:11 +0000
Message-ID: <575722.rc4308622468@nixpkgs.nixlore.dev>
In-Reply-To: <575722.patch.daadf9ea6078@nixpkgs.nixlore.dev>
References: <575722@nixpkgs.nixlore.dev> <575722.patch.daadf9ea6078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722#discussion_r4308622468
X-GitHub-Login: ambroisie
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

Nit: I'd only mention the leaf dependency. 

```suggestion
    # coreaudio-sys requires bindgen
```
