From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.django-filter: 25.1 -> 25.2
Date: Wed, 15 Apr 2026 23:10:31 +0000
Message-ID: <476880.rc3089919912@nixpkgs.nixlore.dev>
In-Reply-To: <476880.patch.a2755f65ee72@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev> <476880.patch.a2755f65ee72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880#discussion_r3089919912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -43,6 +44,11 @@ buildPythonPackage rec {
>    ]
>    ++ lib.concatAttrValues optional-dependencies;
>  
> +  disabledTests = lib.optionals (pythonAtLeast "3.14") [
> +    # wand.exceptions.MissingDelegateError: no decode delegate for this image format `/build/magick-lrArm0xpiV1QwzlZGggxB3ozn5LoEvc0' @ error/constitute.c/ReadImage/752
> +    "test_gif"
> +  ];

Hold on, now also flaky on Python 3.13. 👀
