From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Sun, 16 Aug 2026 20:45:33 +0000
Message-ID: <549751.rc3792781042@nixpkgs.nixlore.dev>
In-Reply-To: <549751.rc3791853988@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.rc3791853988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3792781042
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/check-module-compression.sh b/pkgs/os-specific/linux/kernel/check-module-compression.sh
> @@ -0,0 +1,56 @@
> [...]
> +    case ${compression_algo,,} in
> +    # Nothing to check if gzip or zstd, the kernel does not use any special
> +    # compression parameters with those.
> +    gzip | zstd) ;;
> +    xz)
> +      local module_file
> +      while read -r module_file; do
> +        if ! xz --robot --list --verbose "$module_file" | grep --silent '^block.*\sCRC32$'; then

It doesn't! I was able to successfully load kernel modules compressed with different dictionary sizes, it seems only the CRC type matters.
