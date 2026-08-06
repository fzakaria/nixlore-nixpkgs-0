From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Thu, 06 Aug 2026 18:18:45 +0000
Message-ID: <549751.rc3731069403@nixpkgs.nixlore.dev>
In-Reply-To: <549751.rc3726499151@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.rc3726499151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3731069403
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/check-module-compression.sh b/pkgs/os-specific/linux/kernel/check-module-compression.sh
> @@ -0,0 +1,56 @@
> [...]
> +  local output
> +  for output in $(getAllOutputNames); do
> +    case ${compression_algo,,} in
> +    # Nothing to check if gzip or zstd, the kernel does not use any special
> +    # compression parameters with those.
> +    gzip | zstd) ;;
> +    xz)
> +      local -a bad_module_files

No need to re-declare, I changed to just declare once outside of the outer loop, that way we collect all bad module files for all outputs of a derivation.
