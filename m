From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sun, 04 Jan 2026 19:12:56 +0000
Message-ID: <476401.rc2659867912@nixpkgs.nixlore.dev>
In-Reply-To: <476401.patch.9667e939fa8d@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.patch.9667e939fa8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2659867912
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

_Ideally_, I'd like to have a test that asserts the override still works _and_ asserts the warning is printed. I don't think that's possible with the current `overriding.nix`.

I think we'd need to come up with something that evaluates test cases _within_ a test derivation (similar to CI's `eval` or lib's `lib/tests/test-with-nix.nix` and ), that way we can capture the eval's stderr and make assertions on its content.

This is too complex to be in scope for this PR, and maybe too complex to be worth it for these two test cases. But maybe it'd be useful to have a way to implement more complex `pkgs` tests, like we already have for `lib` tests?
