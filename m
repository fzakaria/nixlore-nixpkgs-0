From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-grammars: implement checkTreeSitterJson escape hatch
Date: Fri, 26 Jun 2026 08:57:17 +0000
Message-ID: <535039.rc3480278562@nixpkgs.nixlore.dev>
In-Reply-To: <535039.patch.0408384d56c3@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev> <535039.patch.0408384d56c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039#discussion_r3480278562
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -201,6 +201,10 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals (!(grammarDrv.checkTreeSitterJson or true)) [

in https://github.com/NixOS/nixpkgs/pull/524887 i saw there’s also excludeBrokenTreeSitterJson, what’s the difference vs this?
