From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 07:03:13 +0000
Message-ID: <505237.rc4119405660@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119405660
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -1,6 +1,35 @@
> [...]
> +  python,
>    pkgs,
> -  toPythonModule,
>  }:
>  
> -toPythonModule (pkgs.gz-math)
> +let
> +  gz-math = pkgs.gz-math.override { python3Packages = python.pkgs; };

gz-math in this case refers to the pure C/C++ package which shouldn't need to be rebuilt with a different python, right? Same with all the others. These problems might be related to your propagatedbuildinputs?
