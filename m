From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 15:14:08 +0000
Message-ID: <522168.rc3289353328@nixpkgs.nixlore.dev>
In-Reply-To: <522168.rc3288246053@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.rc3288246053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3289353328
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -193,8 +195,16 @@ stdenv.mkDerivation (
>          updateScript
>          vscodeVersion
>          ;
> -      fhs = fhs { };
> -      fhsWithPackages = f: fhs { additionalPkgs = f; };
> +      fhs = (fhs { }).overrideAttrs (old: {
> +        strictDeps = true;

The build log says this isn't the right place for this change:
```sh
       > - Attribute `pkgs.antigravity-ide-fhs` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.antigravity-ide-fhs` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
```
