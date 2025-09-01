From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 03:01:36 +0000
Message-ID: <438728.rc2312797345@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312797345
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -19,25 +24,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    passthru = {
> -    tests.version = testers.testVersion {
> -      package = television;
> -      command = "XDG_DATA_HOME=$TMPDIR tv --version";
> -    };
>      updateScript = nix-update-script { };
> +
> +    withPackages = callPackage ./wrapper.nix { television = finalAttrs.finalPackage; };

And define the function itself in the main expression (this also ((roughly)) implements the behavior of `python.withPackages`)

```suggestion
    withPackages =
      f:
      callPackage ./wrapper.nix {
        television = finalAttrs.finalPackage;
        extraPackages = f targetPackages;
      };
```
