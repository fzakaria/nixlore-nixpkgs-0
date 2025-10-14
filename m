From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-mlir: init at 0.4.0.dev20250920
Date: Tue, 14 Oct 2025 23:20:13 +0000
Message-ID: <444813.rc2430730688@nixpkgs.nixlore.dev>
In-Reply-To: <444813.rc2429266293@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev> <444813.rc2429266293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813#discussion_r2430730688
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-mlir/package.nix b/pkgs/by-name/tt/tt-mlir/package.nix
> @@ -0,0 +1,393 @@
> [...]
> +      cp -r ${tt-metal}/lib build/lib
> +      chmod -R u+w build
> +
> +      # For some reason, CMake wants to prefix things in the build directory
> +      # even if they live in the nix store.
> +      mkdir -p build/nix
> +      ln -s /nix/store build/nix/store
> +      popd

```
tt-mlir> CMake Error at build/lib/cmake/xtensor-blas/xtensor-blasConfig.cmake:27 (message):
tt-mlir>   File or directory
tt-mlir>   /build/source/third_party/tt-metal/src/tt-metal/build//nix/store/pbk7djp30mwjlr1qw7z6jqgqmci17jkc-tt-metal-0.63.0/include
tt-mlir>   referenced by variable TEMP_XTENSOR_BLAS_INCLUDE_DIR does not exist !
tt-mlir> Call Stack (most recent call first):
tt-mlir>   build/lib/cmake/xtensor-blas/xtensor-blasConfig.cmake:53 (set_and_check)
tt-mlir>   cmake/CPM.cmake:249 (find_package)
tt-mlir>   cmake/CPM.cmake:720 (cpm_find_package)
tt-mlir>   third_party/CMakeLists.txt:209 (CPMAddPackage)
```
Ah, this is it
