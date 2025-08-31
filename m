From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 23:22:16 +0000
Message-ID: <438728.rc2312670476@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312670476
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/wrapper.nix b/pkgs/by-name/te/television/wrapper.nix
> @@ -0,0 +1,24 @@
> [...]
> +  makeBinaryWrapper,
> +}:
> +
> +lib.makeOverridable (
> +  pkgs: f:
> +  symlinkJoin {
> +    inherit (lib.appendToName "with-pkgs" television) name;
> +    inherit (television) meta;

This prevents breaking some attributes like `meta.pos`

and small nit: usually this would be placed at the bottom of the expression (below the `postBuild` attribute), similar to the base one

```suggestion
    meta = {
      inherit (television.meta)
        description
        longDescription
        homepage
        changelog
        license
        mainProgram
        maintainers
        ;
      };
```
