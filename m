From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix static builds
Date: Thu, 22 Jan 2026 14:13:16 +0000
Message-ID: <482376.rc2717089688@nixpkgs.nixlore.dev>
In-Reply-To: <482376.rc2716888123@nixpkgs.nixlore.dev>
References: <482376@nixpkgs.nixlore.dev> <482376.rc2716888123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482376#discussion_r2717089688
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -90,6 +90,15 @@ let
> [...]
>        ++ lib.optional stdenv.hostPlatform.is64bit "--enable-64bit";
>  
> +    makeFlags = lib.optionals stdenv.hostPlatform.isStatic [
> +      # Don't use the default Make target for static,
> +      # since it builds shared libraries for bundled packages.
> +      "binaries"
> +      "libraries"
> +      "doc"

You're right. Fixed.
