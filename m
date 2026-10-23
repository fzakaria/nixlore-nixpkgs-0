From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trgui-ng: fix build on darwin
Date: Fri, 23 Oct 2026 06:44:30 +0000
Message-ID: <575722.rc4356870183@nixpkgs.nixlore.dev>
In-Reply-To: <575722.rc4308622468@nixpkgs.nixlore.dev>
References: <575722@nixpkgs.nixlore.dev> <575722.rc4308622468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722#discussion_r4356870183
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

Had a look in each repo and at least two of the dependencies in the chain seems to use bindgen:

https://github.com/search?q=repo%3Arustaudio%2Frodio+bindgen&type=code
https://github.com/search?q=repo%3ARustAudio%2Fcpal+bindgen&type=code
https://github.com/search?q=repo%3ARustAudio%2Fcoreaudio-sys+bindgen&type=code

But I might very well be wrong—I have never worked with Rust. In any case, I leave it to you to decide what is best.
