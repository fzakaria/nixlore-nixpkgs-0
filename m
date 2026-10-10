From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{18,19,20,21,22}.llvm: backport Mach-O `strip` fix
Date: Sat, 10 Oct 2026 21:28:42 +0000
Message-ID: <567431.rc4239268165@nixpkgs.nixlore.dev>
In-Reply-To: <567431.patch.b1b08445ae0d@nixpkgs.nixlore.dev>
References: <567431@nixpkgs.nixlore.dev> <567431.patch.b1b08445ae0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567431#discussion_r4239268165
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -282,6 +282,12 @@ stdenv.mkDerivation (
>          # a new arm64 subtype that gives more pointer authentication machinery.
>          # Vendored backport of the patch for LLVM 23
>          (getVersionFile "llvm/backport-minimal-arm64e_x1-support.patch")
> +      ]
> +      ++ lib.optionals (lib.versionOlder release_version "23") [
> +        # macOS 27 requires the string pool to be pointer-aligned when dylibs are linked against the 27.0 SDK.
> +        # While ld64 does align them correctly, they are misaligned by LLVM’s `strip`.
> +        # See: https://github.com/llvm/llvm-project/issues/203678

The PR is referenced from https://github.com/llvm/llvm-project/pull/205044 and, as I understand the context, the backported patch exposed an endianness bug on s390 and _broke the test suite_. I am not sure if we have a lot of s390 users, but I see some patches fixing builds in the merged PR list. So these few can probably be affected by this change.

As I understand, the bug was there all along and it's triggered by the newly added test case. If so, dropping the test part of the backported patch could be an alternative option to another backport.
