From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sat, 10 Oct 2026 19:49:35 +0000
Message-ID: <572563.rc4238982175@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4238982175
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  stdenv,
> +  versionCheckHook,
> +}:
> +let
> +  pname = "nora";
> +  version = "1.3.3";
> +in
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`rec` is no longer preferred; use `finalAttrs` instead. See #315337.
