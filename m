From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Sun, 22 Feb 2026 22:48:26 +0000
Message-ID: <489829.rc2838609606@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2800184819@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2800184819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2838609606
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +let
> +  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +
> +  # Pre-fetched dependencies for cmake FetchContent.
> +  # These are copied into the source tree so cmake finds them locally
> +  # instead of trying to download them (which fails in the sandbox).
> +  cache = [

Vendoring so many things that are stale and that will never get upstreamed is just a very hard sell. That is why this is taking so long for me to make a call here. 

But this will be needed for Frigate 0.17 too and so we probably have to bite the bullet.
