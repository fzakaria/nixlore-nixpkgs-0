From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Fri, 25 Jul 2025 15:30:36 +0000
Message-ID: <427427.rc2231432313@nixpkgs.nixlore.dev>
In-Reply-To: <427427.patch.87f679dc0a94@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev> <427427.patch.87f679dc0a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#discussion_r2231432313
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -23,6 +23,12 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-G9M+1OWp2jlDeSDFagH/YOCdxGQbcru1KFyKEUcMe7g=";
>  
> +  patches =
> +    lib.optional (stdenv.hostPlatform.system == "x86_64-darwin")
> +      # work around rust 1.88 compiler / linker bug for x86_64-darwin
> +      # see: https://github.com/NixOS/nixpkgs/issues/427072

```suggestion
      # work around rust 1.88 compiler / linker bug for x86_64-darwin. This is
      # applied conditionally because it will introduce a performance penalty on
      # other host platforms. NOTE: Please check the patch applies if you update
      # the package on a different platform (e.g x86_64-linux).
      # see: https://github.com/NixOS/nixpkgs/issues/427072
```
