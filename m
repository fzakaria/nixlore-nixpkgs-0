From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: support EROFS store image compression
Date: Fri, 06 Nov 2026 08:05:14 +0000
Message-ID: <583821.rc4490300611@nixpkgs.nixlore.dev>
In-Reply-To: <583821.patch.c2d90831e335@nixpkgs.nixlore.dev>
References: <583821@nixpkgs.nixlore.dev> <583821.patch.c2d90831e335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821#discussion_r4490300611
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/erofs-store-image.nix b/nixos/lib/erofs-store-image.nix
> @@ -9,8 +9,36 @@
> [...]
> +    ) settings
> +  );
> +in
> +lib.optionalString (compression != null && kernelConfig != null) ''
> +  if ! ${hostPkgs.gnugrep}/bin/grep -qx 'CONFIG_${kernelOptions.${algorithm}}=y' ${lib.escapeShellArg (toString kernelConfig)}; then
> +    echo 'virtualisation.nixStoreImageCompression: ${algorithm} requires CONFIG_${kernelOptions.${algorithm}}=y in the guest kernel.' >&2
> +    exit 1
> +  fi

This is the bit I'm least sure we should do. We could choose to let it be a runtime error instead, and document that the kernel needs to have support for the algorithm chosen..?
