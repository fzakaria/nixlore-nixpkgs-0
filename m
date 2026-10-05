From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata, tcl: only use bashNonInteractive where available
Date: Mon, 05 Oct 2026 08:30:50 +0000
Message-ID: <570196.rc4182069048@nixpkgs.nixlore.dev>
In-Reply-To: <570196.patch.fb74e28e384e@nixpkgs.nixlore.dev>
References: <570196@nixpkgs.nixlore.dev> <570196.patch.fb74e28e384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570196#discussion_r4182069048
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -73,12 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  buildInputs = [
> -    bashNonInteractive
> -  ]
> -  ++ lib.optionals (lib.versionAtLeast version "9.0") [
> -    zlib
> -  ];
> +  buildInputs =
> +    lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive

We can actually avoid bash entirely by replacing the [exec magic](https://wiki.tcl-lang.org/page/exec+magic) with a tclsh shebang
