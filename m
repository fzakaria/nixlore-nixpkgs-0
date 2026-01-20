From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 12:44:24 +0000
Message-ID: <481916.rc2708200664@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.62185a208333@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.62185a208333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708200664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/5_2.nix b/pkgs/development/python-modules/django/5_2.nix
> @@ -124,7 +125,8 @@ buildPythonPackage rec {
>      # fails to import github_links from docs/_ext/github_links.py
>      rm tests/sphinx/test_github_links.py
>  
> -    # provide timezone data, works only on linux
> +    # provide timezone data for zoneinfo on darwin and linux
> +    export TZPATH=${tzdata}/${python.sitePackages}/tzdata/zoneinfo

Duplicate
