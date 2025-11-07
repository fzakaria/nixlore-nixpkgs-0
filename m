From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: enable tests
Date: Fri, 07 Nov 2025 18:18:07 +0000
Message-ID: <458720.rc2504892438@nixpkgs.nixlore.dev>
In-Reply-To: <458720.patch.0e70d3eab38d@nixpkgs.nixlore.dev>
References: <458720@nixpkgs.nixlore.dev> <458720.patch.0e70d3eab38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458720#discussion_r2504892438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
> @@ -55,11 +55,25 @@ buildPythonPackage rec {
> [...]
> +    tar xf data.tar.xz
> +    rm -rf BoltzTraP2
> +  '';
> +
> +  pytestFlags = [ "tests" ];
> +
> +  disabledTests = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    "test_DOS_Si"

A short comment would be nice here
