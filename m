From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.redshift-connector: 2.1.8 -> 2.1.9, fixes
Date: Fri, 07 Nov 2025 05:10:17 +0000
Message-ID: <459321.rc2501704793@nixpkgs.nixlore.dev>
In-Reply-To: <459321.patch.e1604ac22848@nixpkgs.nixlore.dev>
References: <459321@nixpkgs.nixlore.dev> <459321.patch.e1604ac22848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459321#discussion_r2501704793
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -51,6 +61,16 @@ buildPythonPackage rec {
>    # integration tests require a Redshift cluster
>    enabledTestPaths = [ "test/unit" ];
>  
> +  disabledTests = [
> +    # AttributeError: 'itertools._tee' object has no attribute 'status_code'

I think this issue was [fixed](https://github.com/pytest-dev/pytest-mock/issues/529) in pytest-mock 3.15.1. We already [bumped](https://github.com/NixOS/nixpkgs/pull/451235) it in staging to this version, but not in master. Please add a comment suggesting re-enabling the tests back once the new pytest-mock hits master.
