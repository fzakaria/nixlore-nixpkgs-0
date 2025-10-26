From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_rt_{}: sha256 -> hash
Date: Sun, 26 Oct 2025 17:16:31 +0000
Message-ID: <453871.rc2463927531@nixpkgs.nixlore.dev>
In-Reply-To: <453871.patch.826567fc2347@nixpkgs.nixlore.dev>
References: <453871@nixpkgs.nixlore.dev> <453871.patch.826567fc2347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453871#discussion_r2463927531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-rt.sh b/pkgs/os-specific/linux/kernel/update-rt.sh
> @@ -55,8 +55,8 @@ update-if-needed() {
>          echo "$nixattr: $cur (up-to-date)"
>          return
>      fi
> -    khash=$(nix-prefetch-url "$mirror/v${major}.x/linux-${kversion}.tar.xz")
> -    phash=$(nix-prefetch-url "$mirror/projects/rt/${branch}/older/patch-${new}.patch.xz")
> +    khash=$(nix-prefetch-url "$mirror/v${major}.x/linux-${kversion}.tar.xz" | xargs nix-hash --type sha256 --to-sri)
> +    phash=$(nix-prefetch-url "$mirror/projects/rt/${branch}/older/patch-${new}.patch.xz" | xargs nix-hash --type sha256 --to-sri)

I'm not sure I understand why we need `xargs` here - shouldn't this return a single hash?
