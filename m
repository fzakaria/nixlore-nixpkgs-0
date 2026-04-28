From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Tue, 28 Apr 2026 07:31:51 +0000
Message-ID: <513771.rc3152297713@nixpkgs.nixlore.dev>
In-Reply-To: <513771.rc3149649805@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.rc3149649805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3152297713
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

This is opposite from matching precedence in .link / .network etc:

> All configuration files are sorted by their filename in
       lexicographic order, regardless of which of the directories they
       reside in. If multiple files specify the same option, the entry in
       the file with the lexicographically latest name will take
       precedence. Thus, the configuration in a certain file may either
       be replaced completely (by placing a file with the same name in a
       directory with higher priority), or individual settings might be
       changed (by specifying additional settings in a file with a
       different name that is ordered later).
