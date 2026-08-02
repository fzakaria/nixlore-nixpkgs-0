From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnused: enable strictDeps, enable structuredAttrs, modernize
Date: Sun, 02 Aug 2026 21:28:14 +0000
Message-ID: <548571.rc3700338675@nixpkgs.nixlore.dev>
In-Reply-To: <548571.patch.8e1d4e81b470@nixpkgs.nixlore.dev>
References: <548571@nixpkgs.nixlore.dev> <548571.patch.8e1d4e81b470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548571#discussion_r3700338675
X-GitHub-Login: SandaruKasa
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

Maybe keep it close to `strictDeps`?
