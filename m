From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] libz: drop
Date: Thu, 03 Dec 2026 21:08:36 +0000
Message-ID: <597089.rc4791520545@nixpkgs.nixlore.dev>
In-Reply-To: <597089.patch.e1ed107c3d4c@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev> <597089.patch.e1ed107c3d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089#discussion_r4791520545
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bazel/package.nix b/pkgs/by-name/ca/cargo-bazel/package.nix
> @@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-KWcxZxzDbiBfBpr37M6HoqHMCYXq6sTVxU9KR3PIiJc=";
>    };
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libz;
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin zlib;

from what i can tell, we can drop this dependency entirely. i can't see any evidence it links to this on darwin, it builds fine without it, and i see no dependency on `libz-sys` (i *do* see a dependency on `miniz_oxide`, but that's pure rust).
