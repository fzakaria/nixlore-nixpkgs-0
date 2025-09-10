From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Wed, 10 Sep 2025 22:53:24 +0000
Message-ID: <441728.rc2338078172@nixpkgs.nixlore.dev>
In-Reply-To: <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2338078172
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -89,6 +91,19 @@ buildPythonPackage rec {
>      torchvision
>    ];
>  
> +  propagatedBuildInputs = [ stdenv.cc.cc ];

A reference in `propagatedBuildInputs` is redundant if you're already linking this path from `$out/$sitePackages/_unsloth_cc.pth`. I can't tell, though, whether it's desirable to bind cc at build time here
