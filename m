From: "mmclinton" <mmclinton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Sat, 18 Jul 2026 17:50:10 +0000
Message-ID: <540834.rc3608870324@nixpkgs.nixlore.dev>
In-Reply-To: <540834.rc3608782783@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev> <540834.rc3608782783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#discussion_r3608870324
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-y0b1ldey/tyQbe4bM2iFqoW8x7IVU73w175VVUezSMw=";
> +  };
> +
> +  cargoHash = "sha256-bgRTWtqq066dSQ6rvjmKS1UVvyYIRucggPyp0n7XX1A=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    clang

It isn't. The stdenv for `buildRustPackage` is GCC-based. clang is needed here because `pipewire-sys/libspa-sys` run bindgen in their build scripts to generate the PipeWire bindings. That said, the manual `clang` + `LIBCLANG_PATH` setup could be implemented a bit more idiomatically. If you want, I'll switch to `rustPlatform.bindgenHook`, which replaces both.
