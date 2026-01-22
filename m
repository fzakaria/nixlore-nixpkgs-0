From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.cyclopts: 4.4.1 -> 4.4.4
Date: Thu, 22 Jan 2026 10:29:35 +0000
Message-ID: <479592.rc2716278714@nixpkgs.nixlore.dev>
In-Reply-To: <479592.rc2688127375@nixpkgs.nixlore.dev>
References: <479592@nixpkgs.nixlore.dev> <479592.rc2688127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479592#discussion_r2716278714
X-GitHub-Login: fabaff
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

Nothing, more a opinionated change.
