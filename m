From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.23.2 -> 1.24.4
Date: Mon, 23 Mar 2026 06:24:16 +0000
Message-ID: <501901.rc2973115063@nixpkgs.nixlore.dev>
In-Reply-To: <501901.patch.3725a34e67b1@nixpkgs.nixlore.dev>
References: <501901@nixpkgs.nixlore.dev> <501901.patch.3725a34e67b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501901#discussion_r2973115063
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -139,16 +104,36 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +    substituteInPlace cmake/libonnxruntime.pc.cmake.in \
> +      --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
> +    echo "find_package(cudnn_frontend REQUIRED)" > cmake/external/cudnn_frontend.cmake
> +  ''
> +  + ''
> +    substituteInPlace onnxruntime/core/platform/posix/env.cc --replace-fail \
> +      'return PathString{};' \
> +      'return PathString("$out/lib/");'

As I understand it, this differs from the earlier version in that "$out" won't be expanded by the shell -- is that intentional? The one prior would have been, which leads me to believe this is a mistake.
