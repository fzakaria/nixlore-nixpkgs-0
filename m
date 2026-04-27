From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.test2ref: 1.1.1 -> 1.2.3
Date: Mon, 27 Apr 2026 09:09:57 +0000
Message-ID: <513821.rc3146124077@nixpkgs.nixlore.dev>
In-Reply-To: <513821.patch.c446952cb03a@nixpkgs.nixlore.dev>
References: <513821@nixpkgs.nixlore.dev> <513821.patch.c446952cb03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513821#discussion_r3146124077
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test2ref/default.nix b/pkgs/development/python-modules/test2ref/default.nix
> @@ -35,11 +42,18 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  disabledTests = [
> +    # AssertionError:
> +    # Only in /build/pytest-of-nixbld/pytest-0/test_known0/ref: file0.txt
> +    # Only in /build/pytest-of-nixbld/pytest-0/test_known0/ref: sub0
> +    "test_known"
> +  ];

OTOH if a test all of a sudden fails after the update then of course it should be part of the same version bump commit.
