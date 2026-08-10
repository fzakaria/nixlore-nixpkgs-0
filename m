From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 10 Aug 2026 11:29:59 +0000
Message-ID: <548582.rc3749056478@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3744920858@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3744920858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3749056478
X-GitHub-Login: nh2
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

@GaetanLepage Note the moving-around of lines is still in in the latest push.
