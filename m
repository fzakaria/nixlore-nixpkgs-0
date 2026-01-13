From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.cyclopts: 4.4.1 -> 4.4.4
Date: Tue, 13 Jan 2026 21:07:38 +0000
Message-ID: <479592.rc2688127375@nixpkgs.nixlore.dev>
In-Reply-To: <479592.patch.91ccbfd0849a@nixpkgs.nixlore.dev>
References: <479592@nixpkgs.nixlore.dev> <479592.patch.91ccbfd0849a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479592#discussion_r2688127375
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
> @@ -61,7 +61,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      syrupy
>    ]
> -  ++ lib.concatAttrValues optional-dependencies;
> +  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);

What's wrong with concatAttrValues?
