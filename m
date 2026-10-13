From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 12:28:20 +0000
Message-ID: <570621.rc4258607114@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4258291753@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4258291753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4258607114
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,10 +24,21 @@ let
>    # Overridings specified through `overridePythonAttrs` will always be applied
>    # before those specified by `overrideAttrs`, even if invoked after them.
>    makeOverridablePythonPackage =
> -    f:
> +    isInitialCall: f:

Me too.

We can remove both `isInitialCall` and the `origArgs'` -> `origArgs` transition if we deprecate the `disabled` argument, but that's too much to land before releasing.

Less aggressively, we could roll back partially and use the `filterOrigArgs` decorator introduced in commit e44f220817aa, at the expense of an extra function call per Python package.

https://github.com/NixOS/nixpkgs/compare/2c025d1bbc8d68e9cc2b17efe4a6a82d7e23598a..ea86b938d49ef01d6ee0dc96bc597306b09b6b17
