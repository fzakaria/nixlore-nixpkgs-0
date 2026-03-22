From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Sun, 22 Mar 2026 17:03:13 +0000
Message-ID: <495836.rc2971774042@nixpkgs.nixlore.dev>
In-Reply-To: <495836.rc2960940042@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev> <495836.rc2960940042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#discussion_r2971774042
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -37,15 +42,22 @@ let
> [...]
> +      ) deterministic-host-uname
> +      ++ lib.optional stdenv.hostPlatform.isCygwin autoreconfHook;
>  
>      buildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
>        zlib
>      ];
>  
> +    autoreconfFlags = if stdenv.hostPlatform.isCygwin then "unix" else null;

Unless this is urgent that would be nice yes
