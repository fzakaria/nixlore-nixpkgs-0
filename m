From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Sun, 12 Jul 2026 00:29:56 +0000
Message-ID: <540720.rc3565324165@nixpkgs.nixlore.dev>
In-Reply-To: <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev> <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#discussion_r3565324165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -468,20 +485,5 @@ lib.extendMkDerivation {
> [...]
> -          -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
> -        ) { } drv
> -        // {
> -          overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
> -        };
> -    in
> -    drv: disablePythonPackage (toPythonModule drv);
> +  transformDrv = toPythonModule;

🚀
