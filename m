From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 13:30:13 +0000
Message-ID: <425773.rc2225625526@nixpkgs.nixlore.dev>
In-Reply-To: <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225625526
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -505,45 +483,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ${if !atLeast17 then "preConfigure" else null} =
> -    ''
> -      chmod +x configure
> -      substituteInPlace configure --replace /bin/bash "${bash}/bin/bash"
> -    ''
> -    + lib.optionalString (!atLeast11) ''
> -      substituteInPlace hotspot/make/linux/adlc_updater --replace /bin/sh "${stdenv.shell}"
> -      substituteInPlace hotspot/make/linux/makefiles/dtrace.make --replace /usr/include/sys/sdt.h "/no-such-path"

I removed these two lines and the build was still successful, so I figured I could remove them. Should I revert?
