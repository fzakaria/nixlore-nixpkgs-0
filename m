From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Tue, 16 Sep 2025 07:46:16 +0000
Message-ID: <443122.rc2351283137@nixpkgs.nixlore.dev>
In-Reply-To: <443122.patch.7f0df78e94f4@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.patch.7f0df78e94f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2351283137
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,58 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +      --replace-fail /lib/modules/ "${kernel.dev}/lib/modules/" \
> +      --replace-fail /sbin/depmod \# \
> +      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +  '';

This contains a lot of package-specific things (i..e code that's not related to how to use `buildKernelModule` and that makes it even more prone to becoming outdated at some point).

Maybe mention that it accepts the same arguments as `mkDerivation` and what it does additionally?
