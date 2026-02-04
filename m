From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Skaware updates January 2026
Date: Wed, 04 Feb 2026 09:58:42 +0000
Message-ID: <484409.rc2763164937@nixpkgs.nixlore.dev>
In-Reply-To: <484409.patch.ab747bf907d1@nixpkgs.nixlore.dev>
References: <484409@nixpkgs.nixlore.dev> <484409.patch.ab747bf907d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484409#discussion_r2763164937
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
> @@ -25,18 +25,17 @@ skawarePackages.buildPackage {
> [...]
> -    "--libdir=\${lib}/lib"
> -    "--libexecdir=\${lib}/libexec"
> -    "--dynlibdir=\${lib}/lib"
> -    "--bindir=\${bin}/bin"
> +    "--libdir=\${out}/lib"
> +    "--libexecdir=\${out}/libexec"
> +    "--dynlibdir=\${out}/lib"
> +    "--bindir=\${out}/bin"

We could be using `${!outputLib}` etc. here to make this easier to change around in the future.
