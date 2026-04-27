From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Mon, 27 Apr 2026 19:20:06 +0000
Message-ID: <513771.rc3149649805@nixpkgs.nixlore.dev>
In-Reply-To: <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3149649805
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -66,11 +66,30 @@ in
> [...]
> +        "sysctl.d/60-nixos.conf".text = lib.concatStrings (
> +          lib.mapAttrsToList (
> +            n: v: lib.optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"
> +          ) config.boot.kernel.sysctl
> +        );
> +      }
> +      (lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 {
> +        "sysctl.d/70-nixos-aslr-entropy.conf".source =

This should probably be less than 70, so users can still use the `config.boot.kernel.sysctl` approach to override whatever we determined is the max for that kernel.
