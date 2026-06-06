From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigtools: disable failing test
Date: Sat, 06 Jun 2026 12:40:12 +0000
Message-ID: <496247.rc3367324626@nixpkgs.nixlore.dev>
In-Reply-To: <496247.rc3322389540@nixpkgs.nixlore.dev>
References: <496247@nixpkgs.nixlore.dev> <496247.rc3322389540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496247#discussion_r3367324626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigtools/default.nix b/pkgs/development/python-modules/sigtools/default.nix
> @@ -31,6 +33,12 @@ buildPythonPackage rec {
>      unittestCheckHook
>    ];
>  
> +  unittestFlags = lib.optionals (pythonAtLeast "3.14") [
> +    "-s sigtools/tests"

Very weird for sure, but I confirm that it's not needed when building `python313Packages.sigtools` but is when building `python314Packages.sigtools`.
