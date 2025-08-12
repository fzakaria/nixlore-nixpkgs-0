From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.inkstitch: 3.1.0 -> 3.2.2
Date: Tue, 12 Aug 2025 12:57:53 +0000
Message-ID: <432955.rc2269763209@nixpkgs.nixlore.dev>
In-Reply-To: <432955.patch.6784df307d00@nixpkgs.nixlore.dev>
References: <432955@nixpkgs.nixlore.dev> <432955.patch.6784df307d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432955#discussion_r2269763209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
> @@ -5,22 +5,45 @@
> [...]
>  }:
>  let
> -  version = "3.1.0";
> +  # on update check compatibility to nixpkgs inkex
> +  version = "3.2.2";
> +
> +  # remove and use nixpkgs version is recent enough
> +  inkex-updated = python3.pkgs.inkex.overrideAttrs (old: rec {

```suggestion
  inkex' = python3.pkgs.inkex.overrideAttrs (old: rec {
```
