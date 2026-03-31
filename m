From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: fix jsPlugins support
Date: Tue, 31 Mar 2026 01:40:56 +0000
Message-ID: <504996.rc3012994653@nixpkgs.nixlore.dev>
In-Reply-To: <504996.patch.e31178db64a7@nixpkgs.nixlore.dev>
References: <504996@nixpkgs.nixlore.dev> <504996.patch.e31178db64a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504996#discussion_r3012994653
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
> @@ -21,31 +32,149 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-IMGrnOZlNmVDBlyWnXflm3G7A4w3uBWc9thOjTELmVs=";
>    };
>  
> -  cargoHash = "sha256-ptLprKpkyAx+5/13MsH6lpnF9gznhsWQbcdoCOiPSXQ=";
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    pname = "oxlint";
> +    version = finalAttrs.version;
> +    src = finalAttrs.src;

```suggestion
    inherit (finalAttrs) pname version src;
```
