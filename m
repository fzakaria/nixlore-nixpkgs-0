From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Wed, 22 Apr 2026 02:04:12 +0000
Message-ID: <500048.rc3121196861@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3121196861
X-GitHub-Login: dotlambda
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

Doesn't

```suggestion
    inherit (finalAttrs) pname version src;
```
work?
