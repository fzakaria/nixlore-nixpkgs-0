From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 13 Aug 2026 03:14:00 +0000
Message-ID: <428871.rc3772120504@nixpkgs.nixlore.dev>
In-Reply-To: <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.patch.785ec6b49ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3772120504
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -141,18 +141,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ++ lib.optionals stdenv.hostPlatform.isCygwin [
>      "SHAREDLIB=cygz.dll"
>      "IMPLIB=libz.dll.a"
> -  ]
> -  ++ lib.optionals shared [
> -    # Note that as of writing (zlib 1.2.11), this flag only has an effect
> -    # for Windows as it is specific to `win32/Makefile.gcc`.
> -    "SHARED_MODE=1"

I'm afraid this is going to trigger a LOT of rebuilds. It was unceremoniously dumped into the args for all shared builds while affecting nothing except win32 builds. Removing it is going to trigger basically rebuilding everything.
