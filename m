From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sat, 10 Oct 2026 19:50:23 +0000
Message-ID: <572563.rc4238984377@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4238984377
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pkgs,
> +  rustPlatform,
> +  stdenv,
> +  versionCheckHook,
> +}:
> +let
> +  pname = "nora";
> +  version = "1.3.3";

Please put these directly into the derivation and reference them via `finalAttrs`. This lets end users override the attributes to e.g. update the package before Nixpkgs has :)
