From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Mon, 29 Dec 2025 20:11:30 +0000
Message-ID: <473362.rc2651692412@nixpkgs.nixlore.dev>
In-Reply-To: <473362.rc2644804778@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.rc2644804778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2651692412
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/default.nix b/pkgs/by-name/ya/yazi/flavors/default.nix
> @@ -0,0 +1,4 @@
> +{ callPackage, ... }:
> +{
> +  gruvbox-dark = callPackage ./gruvbox-dark { };
> +}

You can have a look at how this is done for the aforementioned [yazi plugins](https://github.com/NixOS/nixpkgs/blob/8a5613be5c32e5ca0b8a20afdf644c69c6080fc0/pkgs/by-name/ya/yazi/plugins/default.nix). For now, I suppose something like this will suffice:

```nix
{
  lib,
  callPackage,
}:
let
  root = ./.;
  call = name: callPackage (root + "/${name}") { };
in
lib.pipe root [
  builtins.readDir
  (lib.filterAttrs (_: type: type == "directory"))
  (builtins.mapAttrs (name: _: call name))
]
```
