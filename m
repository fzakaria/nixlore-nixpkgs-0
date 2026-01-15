From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: 0.11.0 -> 0.12.0
Date: Thu, 15 Jan 2026 19:30:35 +0000
Message-ID: <479427.rc2695683002@nixpkgs.nixlore.dev>
In-Reply-To: <479427.patch.42d9ac497135@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev> <479427.patch.42d9ac497135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427#discussion_r2695683002
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -17,35 +17,44 @@
> [...]
> +  boto3,
>    bottle,
>    capstone,
> -  clang,
> -  hexdump,
> -  hypothesis,
> -  jax,
> +  influxdb3-python,

you shouldn't need to pull in `influxdb3-python` as a testing dep? this should only be for upstream benchmark logging and shouldn't be needed downstream.

if it is getting pulled in through something else its an upstream bug.
