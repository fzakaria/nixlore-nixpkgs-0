From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 14 Sep 2025 22:31:34 +0000
Message-ID: <427944.rc2347616613@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347616613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
> @@ -83,14 +86,16 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      "-DCMAKE_BUILD_TYPE=Release"
> -    "-DCMAKE_CXX_COMPILER=${lib.getExe' clr "hipcc"}"
> +    # "-DCMAKE_CXX_COMPILER=${lib.getExe' clr "hipcc"}"
> +    "-DCMAKE_CXX_COMPILER=${lib.getExe' clr "amdclang++"}"
>      # Upstream is migrating to amdclang++, it is likely this will be correct in next version bump
>      #"-DCMAKE_CXX_COMPILER=${lib.getBin clr}/bin/amdclang++"

Drop some/all of these comments?
