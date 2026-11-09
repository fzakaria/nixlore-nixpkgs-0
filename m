From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: fix build on darwin
Date: Mon, 09 Nov 2026 09:08:43 +0000
Message-ID: <585289.rc4511061679@nixpkgs.nixlore.dev>
In-Reply-To: <585289.patch.6412a0674fe4@nixpkgs.nixlore.dev>
References: <585289@nixpkgs.nixlore.dev> <585289.patch.6412a0674fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585289#discussion_r4511061679
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-wodTvVbsouSjH5JDJ2ELlq5p7HRfNwN457gb6tRAkBg=";
>    };
> 
> +  # drvsvg.cpp's POSIX guard misses Darwin, so it falls through to the Windows-only <io.h>
> +  postPatch = ''
> +    substituteInPlace src/drvsvg.cpp \
> +      --replace-fail 'defined (NetBSD) ) && !defined(DJGPP)' 'defined (NetBSD) || defined(__APPLE__) ) && !defined(DJGPP)'
> +  '';

Curious why this is not a source patch by something like a `pkgs.applyPatches` ?
