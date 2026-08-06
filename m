From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Thu, 06 Aug 2026 06:46:50 +0000
Message-ID: <549751.rc3726501498@nixpkgs.nixlore.dev>
In-Reply-To: <549751.r4871786893@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.r4871786893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3726501498
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/check-module-compression.sh b/pkgs/os-specific/linux/kernel/check-module-compression.sh
> @@ -0,0 +1,56 @@
> [...]
> +    # Nothing to check if gzip or zstd, the kernel does not use any special
> +    # compression parameters with those.
> +    gzip | zstd) ;;
> +    xz)
> +      local -a bad_module_files
> +      local module_file
> +      while read -r module_file; do
> +        if ! xz --robot --list --verbose --verbose "$module_file" | grep --silent '^block.*\sCRC32\s'; then

Repeated verbosity is required? And specifically level two (assuming that's how it works)?
