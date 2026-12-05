From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems, bintools-wrapper: fix dynamic linker paths on musl
Date: Sat, 05 Dec 2026 07:10:00 +0000
Message-ID: <593146.rc4809689582@nixpkgs.nixlore.dev>
In-Reply-To: <593146.rc4805374640@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev> <593146.rc4805374640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146#discussion_r4809689582
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -114,6 +114,8 @@ let
>    dynamicLinker =
>      if sharedLibraryLoader == null then
>        ""
> +    else if targetPlatform.libc == "musl" && targetPlatform.muslArch != null then

I'll check that approach later. Actually, the first fix that came to mind was what you just suggested, solving this in the module. I just wanted to make things more generic and standardized.
