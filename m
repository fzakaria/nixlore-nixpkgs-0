From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 21:46:47 +0000
Message-ID: <452948.rc2442613329@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442591883@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442591883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442613329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,18 +18,18 @@
>    versionCheckHook,
>  }:
>  let
> -  version = "0.22.1";
> +  buildPythonPackage' = fn: lib.fix (self: buildPythonPackage (fn self));

Currently I'm imagining that `buildPythonPackage` will need to provide access to multiple "final" attrsets:
1. `pythonAttrs` the final attrs passed to `buildPythonPackage` or `overridePythonAttrs`
2. `finalAttrs` the final attrs passed to the underlying `mkDerivation` call or `overrideAttrs`
3. `finalPackage` the final package produced by `mkDerivation` or `overrideAttrs`

Internally, we could get the last two from `mkDerivation`. We'll have to create our own `pythonAttrs` fixpoint, I'm guessing this will need to be done in `makeOverridablePythonPackage` or a wrapper of it.

EDIT: ideally we'd use `lib.extendMkDerivation`, but IDK if that can support the above
