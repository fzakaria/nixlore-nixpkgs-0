From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: patch python shebangs for `xfs_scrub_all` and `xfs_protofile`
Date: Sun, 07 Dec 2025 20:21:41 +0000
Message-ID: <468758.rc2596576057@nixpkgs.nixlore.dev>
In-Reply-To: <468758.rc2596552672@nixpkgs.nixlore.dev>
References: <468758@nixpkgs.nixlore.dev> <468758.rc2596552672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468758#discussion_r2596576057
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
> @@ -79,6 +82,10 @@ stdenv.mkDerivation rec {
>    # FIXME: forbidden rpath
>    postInstall = ''
>      find . -type d -name .libs | xargs rm -rf
> +
> +    substituteInPlace $bin/sbin/{xfs_scrub_all,xfs_protofile} \
> +      --replace-fail '#!/usr/bin/python3' '#!/usr/bin/env python3'
> +    wrapPythonProgramsIn "$bin/sbin" "$out $pythonPath"

That's a better solution that I was not aware of, thanks !
