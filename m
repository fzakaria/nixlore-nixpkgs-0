From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Fri, 09 Oct 2026 05:08:51 +0000
Message-ID: <512100.rc4226811389@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.8f0495fd3682@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.8f0495fd3682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r4226811389
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -136,10 +136,5 @@ lib.makeExtensible (self: {
> [...]
>    xcode_27 = requireXcode "27" "sha256-k0YuMjPbP5Adnnx6KhQXGRi8kRLPpXJN+EUxpqYHwOE=";
> -  xcode =
> -    self."xcode_${
> -      lib.replaceStrings [ "." ] [ "_" ] (
> -        if (stdenv.targetPlatform ? xcodeVer) then stdenv.targetPlatform.xcodeVer else "12.3"
> -      )
> -    }";
> +  xcode = self.xcode_27;

Let's mention that the new default Xcode version is 27.0 in `doc/release-notes/rl-2611.section.md`
