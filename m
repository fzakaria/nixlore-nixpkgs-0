From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 17:11:34 +0000
Message-ID: <569770.rc4297260128@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4288428948@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4288428948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4297260128
X-GitHub-Login: shamil2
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

Removed the redundant `passthru.node_modules` attribute.
