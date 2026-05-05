From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wml: 2.32.0 -> 2.32.0-unstable-2025-12-23
Date: Tue, 05 May 2026 00:29:52 +0000
Message-ID: <512017.rc3185321811@nixpkgs.nixlore.dev>
In-Reply-To: <512017.patch.9f80ba35a0b7@nixpkgs.nixlore.dev>
References: <512017@nixpkgs.nixlore.dev> <512017.patch.9f80ba35a0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512017#discussion_r3185321811
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wml/package.nix b/pkgs/by-name/wm/wml/package.nix
> @@ -31,22 +31,16 @@ let
> [...]
> -  sourceRoot = "${finalAttrs.src.name}/src";
> -
> -  # https://github.com/thewml/website-meta-language/commit/727806494dcb9d334ffb324aedbf6076e4796299
> -  postPatch = ''
> -    substituteInPlace CMakeLists.txt \
> -      --replace-fail 'CMAKE_MINIMUM_REQUIRED(VERSION 3.0)' 'CMAKE_MINIMUM_REQUIRED(VERSION 3.15)'
> -  '';
> +  sourceRoot = "source/src";

This should still be `sourceRoot = "${finalAttrs.src.name}/src";`, to avoid breaking people with non-default values for https://nixos.org/manual/nixpkgs/unstable/#opt-fetchedSourceNameDefault.
