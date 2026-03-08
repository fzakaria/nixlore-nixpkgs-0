From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sun, 08 Mar 2026 03:42:00 +0000
Message-ID: <497264.rc2901244507@nixpkgs.nixlore.dev>
In-Reply-To: <497264.patch.36ea75a27788@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.patch.36ea75a27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2901244507
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -59,6 +64,11 @@ buildPythonPackage rec {
>      werkzeug
>    ];
>  
> +  disabledTests = lib.optionals (lib.versionAtLeast django.version "6.0") [
> +    "testRandomCharTestModelDuplicate"
> +    "test_should_print_all_signals"
> +  ];

Reason and upstream issue, please.
