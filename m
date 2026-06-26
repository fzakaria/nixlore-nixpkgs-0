From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-grammars: implement checkTreeSitterJson escape hatch
Date: Fri, 26 Jun 2026 15:20:28 +0000
Message-ID: <535039.rc3482356121@nixpkgs.nixlore.dev>
In-Reply-To: <535039.rc3480278562@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev> <535039.rc3480278562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039#discussion_r3482356121
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -201,6 +201,10 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals (!(grammarDrv.checkTreeSitterJson or true)) [

I think I'm going to pull the bumps into the other PR I have and keep this focused around the test/check since I'm not entirely sure about runtime implications and wanted to just get these bumps across for outdated grammars.
