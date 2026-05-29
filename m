From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigtools: disable failing test
Date: Fri, 29 May 2026 05:45:26 +0000
Message-ID: <496247.rc3322389540@nixpkgs.nixlore.dev>
In-Reply-To: <496247.patch.44a11044e48b@nixpkgs.nixlore.dev>
References: <496247@nixpkgs.nixlore.dev> <496247.patch.44a11044e48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496247#discussion_r3322389540
X-GitHub-Login: ShamrockLee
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

Do we only specify the start directory when the Python interpreter version is at least 3.14?
