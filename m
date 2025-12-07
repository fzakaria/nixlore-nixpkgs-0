From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: patch python shebangs for `xfs_scrub_all` and `xfs_protofile`
Date: Sun, 07 Dec 2025 20:39:05 +0000
Message-ID: <468758.rc2596586914@nixpkgs.nixlore.dev>
In-Reply-To: <468758.patch.b40e85fd42ae@nixpkgs.nixlore.dev>
References: <468758@nixpkgs.nixlore.dev> <468758.patch.b40e85fd42ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468758#discussion_r2596586914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
> @@ -51,6 +58,11 @@ stdenv.mkDerivation rec {
>    #   make[1]: *** No rule to make target '\', needed by 'kmem.lo'.  Stop.
>    enableParallelInstalling = false;
>  
> +  postPatch = ''
> +    substituteInPlace {./scrub/xfs_scrub_all.py.in,./mkfs/xfs_protofile.py.in}\
> +      --replace-fail '#!/usr/bin/python3' '#!${lib.getExe pythonEnv}'

```suggestion
      --replace-fail '#!/usr/bin/python3' '#!/usr/bin/env python3'
```
and relying on the automatic shebang fixing doesn't yield the correct result?
