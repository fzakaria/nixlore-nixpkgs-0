From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Fri, 25 Jul 2025 10:01:54 +0000
Message-ID: <427427.rc2230698090@nixpkgs.nixlore.dev>
In-Reply-To: <427427.patch.87f679dc0a94@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev> <427427.patch.87f679dc0a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#discussion_r2230698090
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -23,6 +24,13 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-G9M+1OWp2jlDeSDFagH/YOCdxGQbcru1KFyKEUcMe7g=";
>  
> +  patches =
> +    lib.optional
> +      (lib.hasPrefix "1.88" buildPackages.rustc.version && stdenv.buildPlatform.system == "x86_64-darwin")

Thanks for downstreaming this patch :). I don't like this approach though - why not apply the patch unconditionally? I'll break it down per condition:

- `stdenv.buildPlatform.system ==`: It'd be easier for everyone to know whether the test applies or not, if the patch would be applied without this condition.
- `lib.hasPrefix "1.88" buildPackages.rustc.version`: Do we have an idea for when rustc 1.89 will reach Nixpkgs? If the patch will be applied never the less, would it be bad for rustc 1.89? I think we can trust upstream to update their Cargo.toml file when rustc 1.89 will reach nixpkgs `master`?
