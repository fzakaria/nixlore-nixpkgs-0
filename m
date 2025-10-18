From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 21:23:30 +0000
Message-ID: <452948.rc2442606358@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442592016@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442592016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442606358
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,18 +18,18 @@
> [...]
>  }:
>  let
> -  version = "0.22.1";
> +  buildPythonPackage' = fn: lib.fix (self: buildPythonPackage (fn self));
>  in
> -buildPythonPackage {
> -  inherit version;
> +buildPythonPackage' (self: {

The distinct names were intentional: my simplified wrapper was fixed on the returned package, not the "final" attrs passed to mkDerivation.

As per https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442605635, it's dropped now, so this thread is outdated 🙁
