From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 10:53:34 +0000
Message-ID: <565702.rc4194395801@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4190215038@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4190215038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4194395801
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
> @@ -83,6 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>      # Don’t look in the build directory for bundles. Look only in the store.
>      ./patches/0003-find-bundles-in-store.patch
> +    # Swift Build makes assumptions about the layout of the toolchain (e.g., that paths begin with `usr`) that
> +    # are not true for the toolchain Nixpkgs.
> +    (replaceVars ./patches/0004-Help-Swift-Build-find-things-in-the-store.patch {

That’s part of my 6.4.0 patch series. Not sure how it ended up here.
