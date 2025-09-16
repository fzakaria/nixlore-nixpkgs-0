From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Tue, 16 Sep 2025 07:41:16 +0000
Message-ID: <443122.rc2351265360@nixpkgs.nixlore.dev>
In-Reply-To: <443122.patch.7f0df78e94f4@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.patch.7f0df78e94f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2351265360
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,58 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +```nix
> +  rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
> +```
> +
> +::: {.note}
> +Kernel modules should NOT be in `by-name` scope or be imported in `pkgs/top-level/all-packages.nix`.
> +Top level attributes like `kernel`, `kernelModuleMakeFlags`, `buildKernelModule` are not available there.
> +:::

Rather than going by what it's not, it might make more sense to give some context? I.e. that we have per-version attribute-sets such that we can build modules against misc kernel versions.
