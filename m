From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: patch python shebangs for `xfs_scrub_all` and `xfs_protofile`
Date: Sun, 07 Dec 2025 20:49:31 +0000
Message-ID: <468758.rc2596592856@nixpkgs.nixlore.dev>
In-Reply-To: <468758.rc2596586914@nixpkgs.nixlore.dev>
References: <468758@nixpkgs.nixlore.dev> <468758.rc2596586914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468758#discussion_r2596592856
X-GitHub-Login: SkohTV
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

It does, I wasn't expecting it

I thought it would try to use the the `python3` in current runtime environment,
But it gets turned into `#!/nix/store/dm8[...]4si-python3-3.13.9-env/bin/python3` at some point in the derivation I guess.
