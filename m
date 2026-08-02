From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: Fix build failure
Date: Sun, 02 Aug 2026 12:48:53 +0000
Message-ID: <547098.rc3699060709@nixpkgs.nixlore.dev>
In-Reply-To: <547098.patch.727c76090d4b@nixpkgs.nixlore.dev>
References: <547098@nixpkgs.nixlore.dev> <547098.patch.727c76090d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547098#discussion_r3699060709
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -134,6 +134,11 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.optionals (python.isPy311) [
>      # https://github.com/scipy/scipy/issues/22789 Observed only with Python 3.11
>      "test_funcs"
> +  ] ++ lib.optionals (python.isPy312) [
> +    # occasional failure caused by the non-deterministic (across python version
> +    # and implementation detail) RNG

```suggestion
    # failure caused by the inconsistent RNG implementation across python versions
```
