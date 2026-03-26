From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Thu, 26 Mar 2026 21:58:19 +0000
Message-ID: <501673.rc2997880377@nixpkgs.nixlore.dev>
In-Reply-To: <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2997880377
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etelemetry/default.nix b/pkgs/development/python-modules/etelemetry/default.nix
> @@ -9,22 +10,18 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-UaE5JQhv2AtzXKY7YD2/g6Kj1igKhmnY3zlf1P9B/iQ=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace setup.py --replace-fail "versioneer.get_version()" "'${version}'"
> -  '';
> -

This would revert https://github.com/NixOS/nixpkgs/commit/b39d166a0e0d9e0cd929e11dbe6fe8507abbee44#diff-94334254ce6ce6753fb70941e685d7caa3a616515f6b97b5541fbdfce07c6b1cR24-R26, resulting in nipype failing to build again.

```
Checking runtime dependencies for nipype-1.11.0-py3-none-any.whl
  - etelemetry>=0.3.1 not satisfied by version 0+unknown
```
