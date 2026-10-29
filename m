From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: add intel-graphics-compiler to the ocloc rpath
Date: Thu, 29 Oct 2026 05:08:26 +0000
Message-ID: <580150.rc4408889619@nixpkgs.nixlore.dev>
In-Reply-To: <580150.rc4408862072@nixpkgs.nixlore.dev>
References: <580150@nixpkgs.nixlore.dev> <580150.rc4408862072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580150#discussion_r4408889619
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -66,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
>      } \
>        $out/lib/intel-opencl/libigdrcl.so \
>        $out/lib/libze_intel_gpu.so.1
> +
> +    patchelf --add-rpath ${lib.makeLibraryPath [ intel-graphics-compiler ]} $out/lib/libocloc.so

I went back and forth on this too, but the package seems to be designed so that one RUNPATH list covers all of its libraries, so I'd rather keep it in `--set-rpath`.
