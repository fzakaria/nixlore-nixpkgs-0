From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.9.8 -> 3.9.9
Date: Wed, 16 Sep 2026 00:02:44 +0000
Message-ID: <562060.rc4021307736@nixpkgs.nixlore.dev>
In-Reply-To: <562060.rc4011403502@nixpkgs.nixlore.dev>
References: <562060@nixpkgs.nixlore.dev> <562060.rc4011403502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562060#discussion_r4021307736
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
> @@ -75,8 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoRoot = "src-tauri";
>    buildAndTestSubdir = finalAttrs.cargoRoot;
>  
> -  # Some tests on macOS attempt to retrieve system settings, such as the default browser and system proxy.

Why substitute /usr/bin/false with stdenv.ashell?

These tests haven't really given us any useful information so far; they mostly introduce failures, increase maintenance complexity, and add to compilation time. The tests may be more helpful for upstream development than for us.
