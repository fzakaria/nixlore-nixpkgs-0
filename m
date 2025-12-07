From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 20:40:33 +0000
Message-ID: <461391.rc2596587735@nixpkgs.nixlore.dev>
In-Reply-To: <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596587735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -23,15 +26,46 @@ buildPythonPackage rec {
> [...]
> +  dontUseCmakeConfigure = true; # CMake invoked by install.py
> +
> +  # Can't use cmakeFlags since we do not control invocation of cmake.
> +  # But build-release.sh in ion-c is sensitive to this env variable.
> +  env.CMAKE_FLAGS = "-DCMAKE_SKIP_BUILD_RPATH=ON";
> +
> +  nativeBuildInputs = [
> +    git

```suggestion
    gitMinimal
```
