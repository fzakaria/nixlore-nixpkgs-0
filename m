From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Fri, 24 Apr 2026 11:47:59 +0000
Message-ID: <500048.rc3137464681@nixpkgs.nixlore.dev>
In-Reply-To: <500048.rc3121196861@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.rc3121196861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3137464681
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  inherit (extism-js) version src;
> +
> +  cargoHash = "sha256-9lFX+Q4318ClVIRT4/uCesyNYwU9H2vV+fD3553M2Dc=";
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
> +    inherit (finalAttrs) src;

Not really, it'd just have the `npm-deps` name (`pname` and `version` do not affect it):
https://github.com/NixOS/nixpkgs/blob/2c55b0608dcd35079ea11f501922d3943447279c/pkgs/build-support/node/prefetch-npm-deps/default.nix#L210

This code comes from the manual: https://nixos.org/manual/nixpkgs/unstable/#tauri-hook-example-code-snippet

And buildNpmPackage does something similar, but with `name` instead:
https://github.com/NixOS/nixpkgs/blob/2c55b0608dcd35079ea11f501922d3943447279c/pkgs/build-support/node/build-npm-package/default.nix#L71

Changing `${finalAttrs.pname}-${finalAttrs.version}` to `${finalAttrs.name}` doesn't work because `finalAttrs.name` isn't declared in `buildRustPackage`.
