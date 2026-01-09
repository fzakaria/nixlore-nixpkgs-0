From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 10:04:52 +0000
Message-ID: <477797.rc2675580018@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675580018
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  m4,
> +  libX11,
> +  autoconf,
> +  automake,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation rec {

This one is more of an opinion than a hard requirement: Use [finalAttrs](https://github.com/NixOS/nixpkgs/pull/119942) instead of `rec`. `rec` gets very confusing when writing overlays and such.

The only reason I don't comment on that for Python modules is that buildPythonApplication/etc still don't support finalAttrs iirc
