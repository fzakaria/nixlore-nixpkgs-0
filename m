From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Sun, 22 Mar 2026 19:58:15 +0000
Message-ID: <487341.rc2972002833@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2972002833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -79,33 +101,70 @@ buildPythonPackage rec {
> [...]
>      "cle"
>      "pyvex"
>      "archinfo"
> +    "pypcode"
> +  ];
> +
> +  doCheck = false;
> +  passthru.tests.pytest = angr.overridePythonAttrs (prev: {

```suggestion
  passthru.tests.pytest = finalAttrs.finalPackage.overridePythonAttrs (prev: {
```
