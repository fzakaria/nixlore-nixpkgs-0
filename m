From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xsdata: 26.1 -> 26.2
Date: Fri, 20 Feb 2026 06:01:00 +0000
Message-ID: <492223.rc2831530034@nixpkgs.nixlore.dev>
In-Reply-To: <492223.patch.4d040f82f019@nixpkgs.nixlore.dev>
References: <492223@nixpkgs.nixlore.dev> <492223.patch.4d040f82f019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492223#discussion_r2831530034
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
> @@ -54,7 +54,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>    ]
> -  ++ lib.concatAttrValues optional-dependencies;
> +  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);

```suggestion
  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
```
