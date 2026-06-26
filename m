From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-grammars: implement checkTreeSitterJson escape hatch
Date: Fri, 26 Jun 2026 15:19:00 +0000
Message-ID: <535039.rc3482343499@nixpkgs.nixlore.dev>
In-Reply-To: <535039.rc3480278562@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev> <535039.rc3480278562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039#discussion_r3482343499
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

It looks like the main difference is whether or not it removes the offending JSON file. One is just skipping it during the check phase and one is removing the actual file.
