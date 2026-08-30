From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: Patch to ensure compatibility with pandoc <3.8
Date: Sun, 30 Aug 2026 16:19:56 +0000
Message-ID: <557907.rc3889882814@nixpkgs.nixlore.dev>
In-Reply-To: <557907.r5061299873@nixpkgs.nixlore.dev>
References: <557907@nixpkgs.nixlore.dev> <557907.r5061299873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557907#discussion_r3889882814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -103,6 +103,19 @@ stdenv.mkDerivation (finalAttrs: {
>        ) "--set-default RETICULATE_PYTHON ${pythonWithPackages.interpreter}"}
>    '';
> 
> +  # This patches quarto to be compatible with pandoc <3.8
> +  # This fix will no longer be needed after pandoc updates past 3.8
> +  postFixup = lib.optionalString (lib.versionOlder pandoc.version "3.8")''

```suggestion
  postInstall = ''
```
or ideally in postPatch
