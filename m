From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: Fix cross builds with TCL, and Windows builds
Date: Thu, 03 Sep 2026 13:30:00 +0000
Message-ID: <553056.rc3925056787@nixpkgs.nixlore.dev>
In-Reply-To: <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
References: <553056@nixpkgs.nixlore.dev> <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553056#discussion_r3925056787
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -58,6 +59,33 @@ stdenv.mkDerivation rec {
>      unzip
>      tcl
>    ];
> +
> +  patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

https://github.com/NixOS/nixpkgs/blob/6e90d09d59dde7442b03cde4a2682b415f78848c/lib/systems/default.nix#L32-L47


```suggestion
  patches = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
```
