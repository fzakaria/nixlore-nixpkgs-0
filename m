From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Tue, 27 Oct 2026 12:44:43 +0000
Message-ID: <579299.rc4388801078@nixpkgs.nixlore.dev>
In-Reply-To: <579299.rc4380062361@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.rc4380062361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4388801078
X-GitHub-Login: Skyb0rg007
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

> Here is what I know how level-zero finds the driver:
> 
>     * for /run/opengl-driver/lib we have a patch: https://github.com/NixOS/nixpkgs/blob/4c1d65855ff0c08d01b13abf7b1e09c8b1af10d0/pkgs/by-name/le/level-zero/search-run-opengl-driver.patch#L8
> 
>     * file names: https://github.com/oneapi-src/level-zero/blob/d3b3efbdaa27a0aef9a9812cc8fa4260557c1e7c/source/loader/linux/driver_discovery_lin.cpp#L125
> 
> 
> I have got a different result than yours.

Ahh, https://github.com/NixOS/nixpkgs/pull/575154 was merged a week ago! Running nixpkgs-master works for me; I'm not sure if this PR is necessary anymore because "the npu driver should be installed to run npu tests" is what you want.
