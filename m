From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Sun, 16 Aug 2026 04:36:12 +0000
Message-ID: <428871.rc3790948311@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3790948311
X-GitHub-Login: doronbehar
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

So maybe you could figure out why windows' `lld` doesn't work with this `NIX_LDFLAGS`, and why does Darwin's lld does. Disabling it for windows like this feels a bit inaccurate if we can't answer this question.
