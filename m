From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 20:19:18 +0000
Message-ID: <455775.rc2479408771@nixpkgs.nixlore.dev>
In-Reply-To: <455775.rc2479338053@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.rc2479338053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2479408771
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -1,9 +1,13 @@
> [...]
> +    stdenv
> +    callPackage
> +    config
> +    lib
> +    ;
> +in
>  {
> -  inherit (pkgs) openjfx17 openjfx21 openjfx23;

That's a pretty bad bug in the LSP: these are _outputs_, not inputs, so removing them changes what the package exports.
