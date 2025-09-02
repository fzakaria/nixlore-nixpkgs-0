From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix on aarch64-linux
Date: Tue, 02 Sep 2025 12:34:20 +0000
Message-ID: <439489.rc2315948961@nixpkgs.nixlore.dev>
In-Reply-To: <439489.patch.a449c9706f10@nixpkgs.nixlore.dev>
References: <439489@nixpkgs.nixlore.dev> <439489.patch.a449c9706f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439489#discussion_r2315948961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -316,6 +316,12 @@ buildPythonPackage rec {
>      # https://github.com/pytorch/pytorch/pull/108847
>      ./pytorch-pr-108847.patch
>    ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [

```suggestion
```
Would be cool to have this unconditional to not forget to remove it
