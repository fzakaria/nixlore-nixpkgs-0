From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Tue, 16 Jun 2026 16:41:25 +0000
Message-ID: <531858.rc3422476773@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3422476773
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  };
> +
> +  # crash bundles a patched gdb whose version is tied to the crash release.
> +  # The gdb-16.2.patch below, the Makefile's GDB_16.2_* variables, and the
> +  # upstream README all expect exactly gdb 16.2, so pin it explicitly.
> +  gdbSrc = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gdb/gdb-16.2.tar.gz";
> +    sha256 = "1y1p59sn3a9fws4cnd9j17nmp97sir0v0d3x5rssr01j0d5dmhdx";

Please use `hash` instead (it will need to be recalculated)
