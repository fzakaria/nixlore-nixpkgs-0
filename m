From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasm-pack: 0.13.1 -> 0.14.0, adopt
Date: Sun, 26 Apr 2026 03:19:16 +0000
Message-ID: <511209.rc3142918360@nixpkgs.nixlore.dev>
In-Reply-To: <511209.patch.61eb775af1a1@nixpkgs.nixlore.dev>
References: <511209@nixpkgs.nixlore.dev> <511209.patch.61eb775af1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511209#discussion_r3142918360
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
> @@ -32,13 +32,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    doCheck = false;
>  
>    meta = {
> +    changelog = "https://github.com/wasm-bindgen/wasm-pack/releases/tag/v${finalAttrs.version}";

As-is this is useless when you update by more than one release at once. It's fine if there's nothing better available, but this project does have something better :)

```suggestion
    changelog = "https://github.com/wasm-bindgen/wasm-pack/blob/v${finalAttrs.version}/CHANGELOG.md";
```
