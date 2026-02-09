From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: fix build on systems with older glibc
Date: Mon, 09 Feb 2026 09:04:15 +0000
Message-ID: <487673.rc2781434325@nixpkgs.nixlore.dev>
In-Reply-To: <487673.rc2777433475@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev> <487673.rc2777433475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673#discussion_r2781434325
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
> @@ -321,6 +321,13 @@ stdenv.mkDerivation {
> [...]
>    preConfigure = lib.optionalString stdenv.targetPlatform.isAarch32 "LD=ld.gold";
>  
> +  # Patch shebangs in mk/ scripts that are executed during install.
> +  # Without this, they use /bin/sh which can pick up incompatible
> +  # libraries via LD_LIBRARY_PATH, causing glibc version mismatches.
> +  postConfigure = ''
> +    patchShebangs mk/
> +  '';

Answering my own question:

> Also, "installation" is run in the sandbox, so why would the system's `LD_LIBRARY_PATH` play any role at all anyway?

Not the system's, but the one set in the sandbox for the build.
