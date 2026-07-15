From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoarrow: fix build
Date: Wed, 15 Jul 2026 07:49:03 +0000
Message-ID: <541822.rc3585418365@nixpkgs.nixlore.dev>
In-Reply-To: <541822.patch.d3c939d0feca@nixpkgs.nixlore.dev>
References: <541822@nixpkgs.nixlore.dev> <541822.patch.d3c939d0feca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541822#discussion_r3585418365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoarrow/package.nix b/pkgs/by-name/na/nanoarrow/package.nix
> @@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      cp -r --no-preserve=mode ${finalAttrs.finalPackage.passthru.flatcc-src} ${finalAttrs.finalPackage.passthru.flatcc-src-dest}
>      cp subprojects/packagefiles/flatcc/meson.build ${finalAttrs.finalPackage.passthru.flatcc-src-dest}/
> +
> +    # std::span requires C++20 or later

I opened https://github.com/apache/arrow-nanoarrow/issues/902 for this, let's wait for them to maybe reach a resolution and decide if to `fetchpath` something, or use a more accurate patch written by ourselves.
