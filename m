From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 20:50:15 +0000
Message-ID: <540351.rc4009469036@nixpkgs.nixlore.dev>
In-Reply-To: <540351.patch.d1d238c52f5c@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.patch.d1d238c52f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4009469036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -29,19 +29,21 @@ buildPythonPackage rec {
> [...]
>      pytz
> -  ];
> +  ]
> +  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
>  
>    env.DJANGO_SETTINGS_MODULE = "tests.settings";
>  
> +  optional-dependencies.drf = [ djangorestframework ];

Can we put this below `dependencies`?
