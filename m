From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Tue, 16 Dec 2025 12:53:33 +0000
Message-ID: <470777.rc2623169464@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620807276@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620807276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2623169464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -13,13 +13,16 @@ buildPythonPackage rec {
> [...]
> -    owner = "sassoftware";
> -    repo = "python-keyutils";
> -    rev = version;
> -    sha256 = "0pfqfr5xqgsqkxzrmj8xl2glyl4nbq0irs0k6ik7iy3gd3mxf5g1";
> +  # but github version now 404s
> +  # use pypi instead and disable tests (tests are missing)
> +  src = fetchPypi {
> +    inherit pname version;

If it is not widely used, we can consider that.
