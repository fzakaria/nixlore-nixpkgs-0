From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 16:02:46 +0000
Message-ID: <429553.rc2243175645@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2243161493@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2243161493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243175645
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nodes = {
> +    machine =
> +      { lib, pkgs, ... }:
> +      {
> +        security.audit = {
> +          enable = true;
> +          rules = [
> +            "-a always,exit -F exe=${lib.getExe pkgs.hello} -k nixos-test"

there is maybe/probably better ways than querying stdenv for the bit width, but you get the idea what i am going for i hope
