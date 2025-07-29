From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20.llvm: fix test failure on riscv64
Date: Tue, 29 Jul 2025 12:04:28 +0000
Message-ID: <429279.rc2239584517@nixpkgs.nixlore.dev>
In-Reply-To: <429279.patch.91c5721b41c7@nixpkgs.nixlore.dev>
References: <429279@nixpkgs.nixlore.dev> <429279.patch.91c5721b41c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429279#discussion_r2239584517
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -294,7 +294,18 @@ stdenv.mkDerivation (
>        ++
>          lib.optional (lib.versionAtLeast release_version "15")
>            # Just like the `llvm-lit-cfg` patch, but for `polly`.
> -          (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch");
> +          (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch")
> +      ++
> +        lib.optional (lib.versions.major release_version == "20" && stdenv.hostPlatform.isRiscV)

Oh, I missed that this was platform-conditional — we generally avoid that because it makes it difficult to notice when it no longer applies or otherwise doesn't work when building for other platforms.  If you feel like opening a PR in a few hours to staging once this change shows up there to drop the `isRiscV` check, that would be nice.
