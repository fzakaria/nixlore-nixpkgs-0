From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fabric-servers: init at 1.14-1.21.8
Date: Tue, 25 Nov 2025 15:37:04 +0000
Message-ID: <432803.rc2560469778@nixpkgs.nixlore.dev>
In-Reply-To: <432803.patch.b9c9e086c9ee@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev> <432803.patch.b9c9e086c9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803#discussion_r2560469778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  callPackage,
> +  lib,
> +}:
> +let
> +  older = a: b: lib.versionOlder a.version b.version;
> +  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
> +
> +  versions = builtins.sort older (lib.importJSON ./versions.json);

```suggestion
  escapeVersion = builtins.replaceString "." "_";

  versions = builtins.sort (a: b: lib.versionOlder a.version b.version) (lib.importJSON ./versions.json);
```
