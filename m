From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Thu, 03 Dec 2026 21:04:55 +0000
Message-ID: <561970.rc4791477415@nixpkgs.nixlore.dev>
In-Reply-To: <561970.patch.d177f79145f4@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev> <561970.patch.d177f79145f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970#discussion_r4791477415
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
> @@ -26,6 +26,37 @@
> [...]
> +      rustPlatform.cargoSetupHook
> +      cargo
> +    ];
> +    buildPhase = ''
> +      runHook preBuild
> +      remapFlag="--remap-path-prefix=$NIX_BUILD_TOP=/build"
> +      ${
> +        if stdenv.buildPlatform.isDarwin then

also linux without sandbox need this
also windows need this
