From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Fri, 23 Oct 2026 00:10:34 +0000
Message-ID: <574632.rc4354838893@nixpkgs.nixlore.dev>
In-Reply-To: <574632.rc4338569910@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev> <574632.rc4338569910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#discussion_r4354838893
X-GitHub-Login: ConnorBaker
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

That might be difficult given that we'd likely do that per-requested capability, I imagine, but that means that we have dynamic keys somewhere and it's strongly recommended that the spine of evaluation (attribute set keys) are static. That and it would also depend on the default CUDA package set for which capabilities are supported.
I'm actually curious what the package is supposed to do in the presence of multiple requested capabilities...
