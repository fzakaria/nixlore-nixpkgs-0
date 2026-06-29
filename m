From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix mingw build
Date: Mon, 29 Jun 2026 18:33:55 +0000
Message-ID: <534407.rc3493902407@nixpkgs.nixlore.dev>
In-Reply-To: <534407.patch.9c42762ee8ff@nixpkgs.nixlore.dev>
References: <534407@nixpkgs.nixlore.dev> <534407.patch.9c42762ee8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534407#discussion_r3493902407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -28,14 +30,21 @@ let
> [...]
> -      substituteInPlace library/clock.tcl \
> -        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo" \
> -        --replace "/usr/share/lib/zoneinfo" "" \
> -        --replace "/usr/lib/zoneinfo" "" \
> -        --replace "/usr/local/etc/zoneinfo" ""
> -    ''
> -    + extraPatch;
> +    patches = lib.optionals stdenv.hostPlatform.isMinGW [

This should check if we are cross compiling otherwise this creates an infinite recursion if you do not have cross compilation.
