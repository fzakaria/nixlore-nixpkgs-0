From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backports-zstd: fix hash
Date: Fri, 24 Oct 2025 11:51:31 +0000
Message-ID: <455215.rc2460023252@nixpkgs.nixlore.dev>
In-Reply-To: <455215.patch.57d1e5e1c955@nixpkgs.nixlore.dev>
References: <455215@nixpkgs.nixlore.dev> <455215.patch.57d1e5e1c955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455215#discussion_r2460023252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
> @@ -17,10 +17,16 @@ buildPythonPackage rec {
>      repo = "backports.zstd";
>      tag = "v${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-MRtj40vjCPtV9/RDgun/APzva4lv+TnXeBKD9RNlkII=";
> +    postFetch = ''
> +      rm -r "$out/src/c/zstd"

Should I rather not set `fetchSubmodules = true` and instead fetch the one submodule we actually need in `postFetch`?
