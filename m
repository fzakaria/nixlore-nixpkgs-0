From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Mon, 11 May 2026 07:33:33 +0000
Message-ID: <518950.rc3217037529@nixpkgs.nixlore.dev>
In-Reply-To: <518950.patch.0f2bf59b4a9e@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev> <518950.patch.0f2bf59b4a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#discussion_r3217037529
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -42,6 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
>      rm -r vendor/raylib/{linux,macos,macos-arm64,wasm,windows}
>  
>      patchShebangs --build build_odin.sh
> +  '' + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux" && useWgpu) ''
> +      substituteInPlace vendor/wgpu/wgpu_native_types.odin \
> +          --replace-fail "BINDINGS_VERSION        :: [4]u8{29, 0, 0, 0}" "BINDINGS_VERSION        :: [4]u8{27, 0, 4, 0}" \

This doesn't seem like a good solution, for one we provide something lower as what Odin expects, the Nix wgpu version might also get an update that makes the bindings version wrong (and perhaps also break something)

I'd much rather see an approach where we pull the version we need from the repo ourselves e.g. https://github.com/gfx-rs/wgpu-native/releases/tag/v29.0.0.0
