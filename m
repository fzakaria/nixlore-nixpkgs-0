From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.fs: add missing required locale
Date: Sun, 30 Nov 2025 20:51:20 +0000
Message-ID: <466656.rc2574825610@nixpkgs.nixlore.dev>
In-Reply-To: <466656.patch.db77461f8fac@nixpkgs.nixlore.dev>
References: <466656@nixpkgs.nixlore.dev> <466656.patch.db77461f8fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466656#discussion_r2574825610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -46,6 +47,7 @@ buildPythonPackage rec {
>      mock
>      psutil
>      pytestCheckHook
> +    glibcLocales

```suggestion
  ]
  ++ lib.optionals isPypy [
    glibcLocales
```
or add a comment. Otherwise someone will remove this again.
