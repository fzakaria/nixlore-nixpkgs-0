From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 23:29:51 +0000
Message-ID: <548582.rc3745659642@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3744984350@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3744984350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3745659642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -79,6 +67,27 @@ buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace Cython/Shadow.py \
> +      --replace-fail \
> +        '__version__ = "0.29.37"' \
> +        '__version__ = "${finalAttrs.version}"'
> +  '';
> +
> +  nativeBuildInputs = [

It's not but we should eventually drop cython_0, especially since it doesn't work on Python 3.13+.
