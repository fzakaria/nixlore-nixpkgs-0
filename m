From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 20:34:05 +0000
Message-ID: <452948.rc2442591883@nixpkgs.nixlore.dev>
In-Reply-To: <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442591883
X-GitHub-Login: doronbehar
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

If this transition is that simple, why don't we go all the way and do it in `pkgs/development/interpreters/python/mk-python-derivation.nix`?
