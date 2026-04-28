From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Tue, 28 Apr 2026 07:29:17 +0000
Message-ID: <513771.rc3152285078@nixpkgs.nixlore.dev>
In-Reply-To: <513771.rc3149643646@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.rc3149643646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3152285078
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -66,11 +66,30 @@ in
> [...]
> +      {
> +        "sysctl.d/60-nixos.conf".text = lib.concatStrings (
> +          lib.mapAttrsToList (
> +            n: v: lib.optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"
> +          ) config.boot.kernel.sysctl
> +        );
> +      }
> +      (lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 {

I guess the reasoning there was that it would be too complicated to determine the correct value for all other arches, so this reason no longer exists.
