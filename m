From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufin: 0.13.1 -> 0.15.3
Date: Sun, 13 Sep 2026 10:16:05 +0000
Message-ID: <561497.rc3999355634@nixpkgs.nixlore.dev>
In-Reply-To: <561497.patch.a6703375a1bb@nixpkgs.nixlore.dev>
References: <561497@nixpkgs.nixlore.dev> <561497.patch.a6703375a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561497#discussion_r3999355634
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
> @@ -49,49 +55,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    cmake \
> +      -S . \
> +      -B build-cmake \
> +      -G Ninja \
> +      -DCMAKE_BUILD_TYPE=Release \
> +      -DCMAKE_INSTALL_PREFIX="$out" \
> +      -DRUFIN_BUILD_IDENTITY=stable \
> +      -DRUFIN_CARGO_FROZEN=ON

you should use  `cmakeFlags` instead. Some of these flags will be passed by default by the default configurePhase
