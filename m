From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:27:52 +0000
Message-ID: <440273.rc2328774701@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328646783@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328646783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328774701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -78,23 +78,7 @@ stdenv.mkDerivation (
> [...]
> -        })
> -        (fetchpatch2 {
> -          url = "https://github.com/llvm/llvm-project/commit/9ec115978ea2bdfc60800cd3c21264341cdc8b0a.patch?full_index=1";
> -          stripLen = 1;
> -          hash = "sha256-u0zSejEjfrH3ZoMFm1j+NVv2t5AP9cE5yhsrdTS1dG4=";
> -        })
> -
> -        # FIXME: do we need this after 15?

Apparently not, since we’ve gone this long without it? It was added in 99eeff0f69c527b1cf4b7eb49388955eaab9723f without explanation. I guess it was intended to resolve… an issue with Musl on PowerPC defining `pt_regs`?

I don’t know if the LLDB source would still run into this, but [this Musl commit](https://git.musl-libc.org/cgit/musl/commit/arch?h=v1.1.24&id=6ad514e4e278f0c3b18eb2db1d45638c9af1c07f) implies that it has not been an issue since 2019, regardless of LLVM version. In any case I think we would not accept a patch for an issue with PowerPC and Musl today without it being sent upstream to LLVM or Musl.

The i686 stuff in that patch, I don’t know. It’s not even related to the `<sys/procfs.h>` issue so I don’t know why it was added there in b4ee532f360090c3ed3277e7224763bd6429b412, but I think LLDB on i686 is also marginal enough that any relevant fixes should go upstream, if they’re even still needed. cc @rrbutani who added it.

In any case it would cause a rebuild to port it forward here, of course.
