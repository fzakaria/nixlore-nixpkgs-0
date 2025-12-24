From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Wed, 24 Dec 2025 19:23:02 +0000
Message-ID: <471546.rc2646182679@nixpkgs.nixlore.dev>
In-Reply-To: <471546.rc2645226834@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev> <471546.rc2645226834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#discussion_r2646182679
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
> @@ -85,6 +85,8 @@ buildPythonPackage rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> +  enabledTestPaths = [ "tests/torchtune" ];

Added a comment. TL;dr `regression` and `recipies` tests are likely to become unusable over time -- `regression` depends on a specific Llama model (which is likely to be  outdated) and `recipies` tests sample code (which often falls to get updated as the main code changes).
