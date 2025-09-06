From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:50:44 +0000
Message-ID: <440273.rc2328052061@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326801919@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326801919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328052061
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -163,37 +160,14 @@ stdenv.mkDerivation (
> [...]
> -          src = ../libcxxabi/wasm.patch;
> -          substitutions = [
> -            "--replace-fail"
> -            "/cmake/"
> -            "/llvm/cmake/"
> -          ];
> -        })
> -      ]

You mean, because it leaves the Musl patch when it shouldn’t, and I incorrectly deleted the Musl patch as unreferenced in an earlier commit? Yes, good catch; will fix.
