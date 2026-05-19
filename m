From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 13:56:37 +0000
Message-ID: <521761.rc3266855746@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266496593@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266496593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266855746
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,30 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
>      zstd
>      opusfile
>      openssl
> -    spirv-cross
> +    hicolor-icon-theme
> +    libzip
>      mimalloc
> +    glslang

I was getting 

```console
       > Found CMake: /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/bin/cmake (4.1.2)
       > Run-time dependency glslang found: NO (tried pkgconfig, framework and cmake)
       > Looking for a fallback subproject for the dependency glslang (modules: glslang::glslang, glslang::glslang-default-resource-limits)
       > ERROR: Subproject glslang is buildable: NO
       >
       > src/renderer/common/shaderlib/meson.build:17:14: ERROR: Automatic wrap-based subproject downloading is disabled
       >
       > A full log can be found at /nix/var/nix/b/6zxr6yd35n7hsjci1vbdxnh6n2/source/build/meson-logs/meson-log.txt
       For full logs, run:
           nix log /nix/store/20kd0l7120wn1fn8cr1s921sh2rq4blk-taisei-1.4.4.drv
```

Removing it with spriv-cross would look like what?
