From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Mon, 05 Jan 2026 19:30:26 +0000
Message-ID: <476401.rc2662578650@nixpkgs.nixlore.dev>
In-Reply-To: <476401.rc2659867912@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.rc2659867912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2662578650
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -446,20 +446,6 @@ let
> [...]
> -      };
> -      overridePythonAttrs-override-clangStdenv-deprecated-nested = {
> -        expr =
> -          (package-stub-gcc.overridePythonAttrs {
> -            stdenv = pkgs.clangStdenv;
> -          }).stdenv;
> -        expected = pkgs.clangStdenv;
> -      };

Agreed. If #477208 or another PR has a solution, it can revert this commit or introduce a new equivalent test. I don't want to block this PR by waiting for a solution.
