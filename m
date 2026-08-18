From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 18 Aug 2026 08:02:25 +0000
Message-ID: <551178.rc3802172928@nixpkgs.nixlore.dev>
In-Reply-To: <551178.rc3774893237@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.rc3774893237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3802172928
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config/nix-unit.nix b/pkgs/test/config/nix-unit.nix
> @@ -0,0 +1,904 @@
> [...]
> +#
> +{
> +  nixpkgsPath ? ../../..,
> +  pkgs ? import nixpkgsPath { },
> +}:
> +let
> +  lib = pkgs.lib;
> +  system = "x86_64-linux";

> Also what are the pros/cons of pkgs.lib vs import (nixpkgsPath + "/lib") vs import ../../../lib?

I think 1 and 2 are mostly equivalent. 3 is a hard path dependency, so injecting a different path is not possible anymore. But i think any of these is fine, just a matter of taste.
