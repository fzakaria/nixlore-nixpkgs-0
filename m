From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Fri, 14 Aug 2026 17:32:03 +0000
Message-ID: <428871.rc3785922691@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3785922691
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
>          [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
>        );
>      }
> -    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
> +    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld" && !stdenv.hostPlatform.isWindows) {

`lld` is the linker from the LLVM project and probably would be used anywhere that clang is likely to be used. So you're dealing with all of the Darwin family, any Linux bases that use an llvm-based stdenv, about a third of the Windows environments. I don't know about other OS families.
