From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Thu, 12 Feb 2026 23:17:45 +0000
Message-ID: <489829.rc2801502153@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2800184819@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2800184819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2801502153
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

> Using eigen 3.4.1 instead of 3.4.0 is feasible with a small patch though.

And now please send the patch upstream.
