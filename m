From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems, bintools-wrapper: fix dynamic linker paths on musl
Date: Fri, 04 Dec 2026 20:11:25 +0000
Message-ID: <593146.rc4805374640@nixpkgs.nixlore.dev>
In-Reply-To: <593146.patch.55ed58c93b09@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev> <593146.patch.55ed58c93b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146#discussion_r4805374640
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -114,6 +114,8 @@ let
>    dynamicLinker =
>      if sharedLibraryLoader == null then
>        ""
> +    else if targetPlatform.libc == "musl" && targetPlatform.muslArch != null then

Unless I'm missing some complex interaction here, I think `${sharedLibraryLoader}/lib/libc.so` would do the trick with less logic. Perhaps then we could also avoid `muslArch`.
