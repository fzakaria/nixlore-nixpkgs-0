From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: enable upstream system tests
Date: Thu, 09 Jul 2026 15:20:52 +0000
Message-ID: <519044.rc3552778243@nixpkgs.nixlore.dev>
In-Reply-To: <519044.rc3516733018@nixpkgs.nixlore.dev>
References: <519044@nixpkgs.nixlore.dev> <519044.rc3516733018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519044#discussion_r3552778243
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shadow/system.nix b/nixos/tests/shadow/system.nix
> @@ -0,0 +1,242 @@
> +{ pkgs, ... }:
> +let
> +  # Pull the system test suite directly from the shadow source tree
> +  shadowSrc = pkgs.shadow.src;
> +
> +  # Create derivations for pytest-mh and pytest-ticket, which are upstream test framework dependencies
> +  pytest-mh = pkgs.python3Packages.buildPythonPackage rec {

Using the `finalAttrs` pattern now, and also using it on the separate PRs created to add these packages to nixpkgs (see https://github.com/NixOS/nixpkgs/pull/519044#discussion_r3552705801)
