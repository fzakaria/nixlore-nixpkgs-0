From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scanpy: skip failing test
Date: Sun, 21 Sep 2025 11:35:55 +0000
Message-ID: <444787.rc2366189413@nixpkgs.nixlore.dev>
In-Reply-To: <444787.patch.a1f7894b5c43@nixpkgs.nixlore.dev>
References: <444787@nixpkgs.nixlore.dev> <444787.patch.a1f7894b5c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444787#discussion_r2366189413
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -165,6 +165,9 @@ buildPythonPackage rec {
>  
>      # fails to find the trivial test script for some reason:
>      "test_external"
> +
> +    # AssertionError: Not equal to tolerance rtol=1e-07, atol=0
> +    "test_connectivities_euclidean"

@GaetanLepage will we remember to re-enable it in the next release when the test is [fixed upstream](https://github.com/scverse/scanpy/commits/main/tests/test_neighbors.py)?
