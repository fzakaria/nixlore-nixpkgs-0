From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Tue, 13 Oct 2026 09:54:07 +0000
Message-ID: <570872.rc4257186769@nixpkgs.nixlore.dev>
In-Reply-To: <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4257186769
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -522,6 +522,16 @@ let
> [...]
> +      overridePythonAttrs-deprecated-arg-stdenv = {
> +        expr =
> +          (package-stub-gcc.overridePythonAttrs {
> +            stdenv = pkgs.clangStdenv;
> +          })
> +            ? meta.problems.buildPythonPackage-internal-stdenv;
> +        expected = true;
> +      };

Thanks for adding a test. I checked this locally, and some variations in the repl. Seems to be working correctly.
