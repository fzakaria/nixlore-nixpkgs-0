From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 11:55:57 +0000
Message-ID: <570621.rc4258291753@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4258291753
X-GitHub-Login: MattSturgeon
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

I don't love needing to track `isInitialCall`, `makeOverridablePythonPackage` is much more elegant without it. Maybe it's a necessary evil for now 🤔
