From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 09 Jul 2026 07:27:34 +0000
Message-ID: <498040.rc3549718545@nixpkgs.nixlore.dev>
In-Reply-To: <498040.r4660798802@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.r4660798802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3549718545
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -335,14 +350,22 @@ in
> [...]
> +    hash = "sha256-ArmNLA71YRNpBAMlWxwBzUroMFjhyZ2ZsjX8JNc4pH4=";
> +  };
> +
> +  cargoRoot = "rust";
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-cargo-deps";
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";

```suggestion
    inherit (finalAttrs) pname version src cargoRoot;
```
