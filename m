From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 23:47:28 +0000
Message-ID: <456329.rc2471369291@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2470696277@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2470696277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2471369291
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -75,40 +85,47 @@ buildPythonPackage {
>      typing-extensions
>    ];
>  
> -  pythonImportsCheck = [ "paddle" ];
> +  pythonImportsCheck = lib.optionals stdenv.hostPlatform.isLinux [ "paddle" ];

A segmentation fault occurs inside the sandbox on aarch64-darwin, but there are no problems outside the sandbox
