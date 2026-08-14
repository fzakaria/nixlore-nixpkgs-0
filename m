From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnused: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 12:47:17 +0000
Message-ID: <548571.rc3783712865@nixpkgs.nixlore.dev>
In-Reply-To: <548571.rc3700338675@nixpkgs.nixlore.dev>
References: <548571@nixpkgs.nixlore.dev> <548571.rc3700338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548571#discussion_r3783712865
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
> @@ -24,13 +24,18 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = "patchShebangs ./build-aux/help2man";
>  
>    # Prevents attempts of running 'help2man' on cross-built binaries.
>    env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
>      PERL = "missing";
>    };
>  
> +  __structuredAttrs = true;

If you like - I'm used to putting it just above `meta`.
