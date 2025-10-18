From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 21:22:35 +0000
Message-ID: <452948.rc2442606094@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442591883@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442591883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442606094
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

It will be a bit more complicated to do it "properly". It needs to be integrated with `mkDerivation` and `makeOverridablePythonPackage`.
