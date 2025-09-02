From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 00:46:40 +0000
Message-ID: <438978.rc2314698854@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314584530@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314698854
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  xorg,
> +  build ? "103187",
> +  libraries ? [ ],
> +  platform ? "linux-x86-64",
> +  version ? "19.05",

> what does FOD mean?

fixed-output derivation, which is any fetcher with a hash provided

> as for build, platform, version and libraries, they should be attrs?

- platform is taken from `stdenv.hostPlatform.system` (so it depends on the host machine and how Nixpkgs were imported),
- version? 100% must be an attr,
- libraries? normally attr as well (`buildInputs`), unless it's meant to be an extendable package (like DWM or ST, which is supposed to be patched, often with support of other libraries), in which case this arg is called `extraLibraries` and is appended to `buildInputs`
- and I'm too lazy to look up where `build` is used
