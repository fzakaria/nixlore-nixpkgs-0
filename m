From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:44:15 +0000
Message-ID: <442910.rc2549811026@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549811026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,184 @@
> [...]
> +      throw "package.json exists, but npmDepsHash was not provided"
> +    else if builtins.pathExists "${src}/js" || builtins.pathExists "${src}/css" then
> +      # An app might ship some Javascript/CSS without npm, but then these are the source files and not compiled ones.
> +      stdenvNoCC.mkDerivation {
> +        inherit version src;
> +        pname = "${pname}-direct";
> +
> +        patchPhase = ''

```suggestion
        postPatch = ''
```
