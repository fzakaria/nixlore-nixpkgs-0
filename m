From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 03:39:33 +0000
Message-ID: <480103.rc2700599642@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700599642
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,161 @@
> [...]
> +  pixinsight = callPackage ./. { };
> +  inherit (pixinsight) pname version appname;
> +
> +  # For CUDA support (PixInsight only ships with `libtensorflow-cpu`)
> +  #
> +  # Some popular plugins (e.g. RC Astro plugins) check `libtensorflow.so` for
> +  # embedded `VERS_1.0` string, absent in variant shipped with `tensorflow-bin`
> +  libtensorflow-gpu = callPackage ./libtensorflow-gpu.nix { };

Could perhaps make this an override option and use the regular libtensorflow when those plugins aren't needed.
