From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems, bintools-wrapper: fix dynamic linker paths on musl
Date: Sat, 05 Dec 2026 07:06:18 +0000
Message-ID: <593146.rc4809674609@nixpkgs.nixlore.dev>
In-Reply-To: <593146.rc4805374640@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev> <593146.rc4805374640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146#discussion_r4809674609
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

Okay, I see where you're coming from here. I think this could be better fixed in the nixos/ldso module instead. Maybe we could create a derivation to expand the glob at build time, and from there, generate a tmpfiles.d entry file containing a non-glob path. The non-musl dynamic linkers are also selected by globbing, so this would make the solution more robust. 

I also checked nix-ld the package and also the module. I couldn't see why the glob wouldn't already be expanded by bash in those builders, but if it isn't, it probably wouldn't be too hard to force glob expansion there.
