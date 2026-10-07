From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Wed, 07 Oct 2026 15:27:00 +0000
Message-ID: <571272.rc4208710163@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4208710163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -79,8 +81,41 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -  passthru.tests = {
> -    inherit (nixosTests) immich;
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) immich;
> +    };
> +
> +    immich-models = python.pkgs.buildPythonPackage (finalAttrs: {

Can we move this at least in its own file? I am fine with keeping it in this directory.
