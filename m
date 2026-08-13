From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Thu, 13 Aug 2026 11:24:49 +0000
Message-ID: <551178.rc3774893237@nixpkgs.nixlore.dev>
In-Reply-To: <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3774893237
X-GitHub-Login: MattSturgeon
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

Lets pull these up into parameters and attempt to use `currentSystem`.

Also what are the pros/cons of `pkgs.lib` vs `import (nixpkgsPath + "/lib")` vs `import ../../../lib`?


```suggestion
  system ? builtins.currentSystem or "x86_64-linux",
  pkgs ? import nixpkgsPath { inherit system; },
  lib ? pkgs.lib,
}:
let
  # Arbitrary system used in tests
  system = "x86_64-linux";
```
