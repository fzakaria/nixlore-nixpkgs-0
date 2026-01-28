From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 21:35:57 +0000
Message-ID: <484655.rc2738713851@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737154701@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737154701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2738713851
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation {
>    configurePlatforms = [ ];
>    buildInputs = [
>      topkg
> -    cmdliner
> +    (if lib.versionAtLeast version "0.9.10" then cmdliner else cmdliner_1)

This would be very bad. I want `uuidm` (as any other maintained library) to use the latest / default version of `cmdliner`, not a specific pinning at `2.1` (that has nothing special beyond being the current version as of today, 2026-01-28).
