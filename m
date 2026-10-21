From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Wed, 21 Oct 2026 15:15:45 +0000
Message-ID: <574632.rc4338548430@nixpkgs.nixlore.dev>
In-Reply-To: <574632.patch.8e89b89ad1d0@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev> <574632.patch.8e89b89ad1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#discussion_r4338548430
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> +  pname = "flashinfer-jit-cache";
> +  # flashinfer requires the exact same version for the jit cache
> +  inherit (flashinfer-python) version src;
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  build-system = [

All of these are build system requirements? None are dependencies?
