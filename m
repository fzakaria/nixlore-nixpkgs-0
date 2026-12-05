From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paxtest: fix build and mprotect tests on aarch64-linux
Date: Sat, 05 Dec 2026 01:50:56 +0000
Message-ID: <587788.rc4808291852@nixpkgs.nixlore.dev>
In-Reply-To: <587788.rc4807336587@nixpkgs.nixlore.dev>
References: <587788@nixpkgs.nixlore.dev> <587788.rc4807336587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587788#discussion_r4808291852
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paxtest/package.nix b/pkgs/by-name/pa/paxtest/package.nix
> @@ -20,10 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      substituteInPlace src/Makefile.psm \
>        --replace-fail 'chmod 755 ../$@' 'chmod 755 $@'
> +
> +    # aarch64 falls back to the x86 `ret` shellcode (SIGILL)
> +    substituteInPlace src/shellcode.h \
> +      --replace-fail '#elif defined(__arm__) && !defined(__arch64__)' '#elif defined(__aarch64__)
> +    #define SHELLCODE_RETURN "\xc0\x03\x5f\xd6"
> +    #elif defined(__arm__) && !defined(__arch64__)'

sent it upstream in https://github.com/opensrcsec/paxtest/pull/2 and linked it in the comment, though upstream looks pretty much unmaintained so i'm not expecting it to land
