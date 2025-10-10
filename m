From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 17:13:25 +0000
Message-ID: <450602.rc2421303699@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.447150af5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2421303699
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -49,13 +49,15 @@ buildPythonPackage {
> [...]
>        version = "0.24.0";
>        src = fetchPypi {
>          inherit version;
>          inherit (tree-sitter) pname;
>          hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
>        };
> +      # No tests in the pypi source
> +      doCheck = false;

Fetching from github would also be fine, probably preferable. Assuming it has the required tag.

I only used fetchPypi because it matched what the base package was using at the time.
