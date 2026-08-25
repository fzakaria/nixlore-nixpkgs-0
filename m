From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Tue, 25 Aug 2026 21:04:26 +0000
Message-ID: <549751.rc3857388001@nixpkgs.nixlore.dev>
In-Reply-To: <549751.rc3791855189@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.rc3791855189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3857388001
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
> @@ -59,7 +59,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    # Allow the kernel module to be loaded manually
>    + lib.optionalString withDriver ''
>      pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux/
> -      xz -k chipsec.ko
> +      xz --check=crc32 --lzma2=dict=1MiB -k chipsec.ko

Sounds good! Latest changes to this PR have changed the setup hook to just export the needed environment variables for XZ to produce compressed kernel modules that can properly be decompressed by the kernel natively, resulting in a much smaller set of changes.
