From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 21:24:01 +0000
Message-ID: <569770.rc4288428948@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4288428948
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -230,11 +193,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      jsonschema = {
> +      cli = "${finalAttrs.finalPackage}/share/cli.json";
>        config = "${finalAttrs.finalPackage}/share/config.json";
>        theme = "${finalAttrs.finalPackage}/share/theme.json";
> -      tui = "${finalAttrs.finalPackage}/share/tui.json";
>      };
> -    node_modules = node_modules finalAttrs;
> +    inherit (finalAttrs) node_modules;

This is now redundant: we don't need a passthru attr if the attr is a drv-attr anyway.


```suggestion
```
