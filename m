From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 20:34:42 +0000
Message-ID: <452948.rc2442592016@nixpkgs.nixlore.dev>
In-Reply-To: <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442592016
X-GitHub-Login: doronbehar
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

Nitpick: Since throughout Nixpkgs we use the `finalAttrs` name here, I'd recommend to use it here too.
