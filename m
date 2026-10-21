From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Wed, 21 Oct 2026 17:13:41 +0000
Message-ID: <574632.rc4339733831@nixpkgs.nixlore.dev>
In-Reply-To: <574632.rc4338569910@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev> <574632.rc4338569910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#discussion_r4339733831
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +  # The `flashinfer-jit-cache` distribution is only a shim discovering the per-architecture
> +  # providers (`flashinfer-jit-cache-smXX`) which contain the AOT-compiled kernels.
> +  # Build one provider wheel per architecture, all installed alongside the shim, as they share the
> +  # `flashinfer_jit_cache` python package.
> +  preBuild = ''
> +    for arch in "''${cudaCapabilities[@]}"; do

Would it be possible to move these into separate derivations for each capability? I looks like there’s no intersection between them.
