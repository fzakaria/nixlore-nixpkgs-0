From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Mon, 27 Apr 2026 19:19:00 +0000
Message-ID: <513771.rc3149643646@nixpkgs.nixlore.dev>
In-Reply-To: <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3149643646
X-GitHub-Login: flokli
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

There's other architectures than aarch64 and x86_64. Either this line here should apply for non-x86 or the conditional in L117 should be for non-aarch64, to avoid not setting this at all for other arches (grepping for the symbol, it seems to be widely available in other places too).

I'd personally be more in favor of just reading from the kernel config unconditionally, for all arches. There's no reason to treat x86 (or other arches where this is a static number) differently than others.
