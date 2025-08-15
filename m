From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fabric-servers: init at 1.14-1.21.8
Date: Fri, 15 Aug 2025 03:34:50 +0000
Message-ID: <432803.rc2278156193@nixpkgs.nixlore.dev>
In-Reply-To: <432803.patch.b9c9e086c9ee@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev> <432803.patch.b9c9e086c9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803#discussion_r2278156193
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  );
> +
> +  packages = lib.mapAttrs (_: args: callPackage ./derivation.nix args) versions';
> +in
> +lib.recurseIntoAttrs (
> +  packages
> +  // {
> +    fabric = builtins.getAttr "fabric-${escapeVersion latest.version}" packages;

getAttr is unnecessary here

```suggestion
    fabric = packages."fabric-${escapeVersion latest.version}";
```
