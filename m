From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: enable structuredAttrs
Date: Tue, 03 Nov 2026 16:03:57 +0000
Message-ID: <582472.rc4457202479@nixpkgs.nixlore.dev>
In-Reply-To: <582472.patch.e1e8cb6c7679@nixpkgs.nixlore.dev>
References: <582472@nixpkgs.nixlore.dev> <582472.patch.e1e8cb6c7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582472#discussion_r4457202479
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -37,7 +39,7 @@ rustPlatform.buildRustPackage {
>  
>    buildInputs = lib.optional needNixInclude nix ++ [ boost ];
>  
> -  cargoBuildFlags = lib.concatMapStrings (c: "-p ${c} ") crates;
> +  cargoBuildFlags = lib.map (c: "--package=${c}") crates;

```suggestion
  cargoBuildFlags = map (c: "--package=${c}") crates;
```
