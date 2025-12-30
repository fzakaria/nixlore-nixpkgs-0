From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Tue, 30 Dec 2025 12:26:51 +0000
Message-ID: <472287.rc2652902876@nixpkgs.nixlore.dev>
In-Reply-To: <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r2652902876
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -108,7 +109,7 @@ lib.extendMkDerivation {
>            cargoDeps
>          else if cargoLock != null then
>            importCargoLock cargoLock
> -        else if args.cargoHash or null == null then
> +        else if finalAttrs.cargoHash == null then

The closest solution to override `cargoHash` at the main package and override the rest of `cargoDeps` attributes at `cargoDeps` is to
- Select the candidate using the initial attribute
- Define the cargo vendor candidate with `finalAttrs.cargoHash`.

```suggestion
        else if cargoHash == null then
```
