From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{pygame,pytest-markdown-docs,pysdl2}: fix build
Date: Sun, 25 Jan 2026 22:41:38 +0000
Message-ID: <483784.rc2725987980@nixpkgs.nixlore.dev>
In-Reply-To: <483784.patch.4d48c003d443@nixpkgs.nixlore.dev>
References: <483784@nixpkgs.nixlore.dev> <483784.patch.4d48c003d443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483784#discussion_r2725987980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-markdown-docs/default.nix b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>  
>    build-system = [ poetry-core ];
>  
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];

That is automatic if you configure pythonRelaxDeps. Remove it.
