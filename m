From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Mon, 26 Oct 2026 17:20:19 +0000
Message-ID: <579299.rc4380303255@nixpkgs.nixlore.dev>
In-Reply-To: <579299.rc4380062361@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.rc4380062361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4380303255
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -73,6 +75,12 @@ stdenv.mkDerivation rec {
>      cmake --install . --component fw-npu
>    '';
>  
> +  postFixup = ''
> +    for binary in "$validation"/bin/*; do
> +      wrapProgram "$binary" --prefix LD_LIBRARY_PATH : "$out/lib"

By using `patchelf --add-rpath "$out/lib" "$binary"`, local verification failed.

I checked the strace result, dlopen() is called from libze_loader.so, whose own RUNPATH and selects the system driver.

These are just validation binaries, create a wrapper should be fine, IMO.
