From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 12:43:43 +0000
Message-ID: <481916.rc2708198499@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.62185a208333@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.62185a208333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708198499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/5_2.nix b/pkgs/development/python-modules/django/5_2.nix
> @@ -54,12 +54,13 @@ buildPythonPackage rec {
>  
>    patches = [
>      (replaceVars ./django_5_set_zoneinfo_dir.patch {
> -      zoneinfo = tzdata + "/share/zoneinfo";
> +      zoneinfo = tzdata + "/${python.sitePackages}/tzdata/zoneinfo";

This looks correct to me. Do you know why `python3Packages.django_5` doesn't currently fail to build?
