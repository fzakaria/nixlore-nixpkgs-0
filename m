From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Thu, 11 Sep 2025 07:50:14 +0000
Message-ID: <441728.rc2339220430@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338121674@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338121674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2339220430
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
> [...]
> -          ps.unsloth-zoo
> -        ];
> -      }
> -      ''
> +    tester = cudaPackages312.writeGpuTestPython {
> +        libraries = ps: [ ps.unsloth ps.unsloth-zoo ];
> +      } ''
>          import sys

Good suggestion, just did that!
