From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Sun, 12 Jul 2026 17:24:59 +0000
Message-ID: <541022.rc3566764983@nixpkgs.nixlore.dev>
In-Reply-To: <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3566764983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -87,6 +87,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>          version = "0.17.21";
>          hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
>        };
> +      patches = (old.patches or [ ]) ++ [ ./ruamel-yaml-python314.patch ];
>      }))

```suggestion
```
This is not allowed. Put it in overrideScope instead.
But can't we just add to to pythonRelaxDeps? https://gitlab.com/fdroid/fdroidserver/-/commit/5887c5e8dbcf01f15ee67f108eed04b81bfd31c5
