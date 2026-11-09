From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/filesender: re-introduce
Date: Mon, 09 Nov 2026 06:56:37 +0000
Message-ID: <583660.rc4510142335@nixpkgs.nixlore.dev>
In-Reply-To: <583660.patch.914ae9ecc179@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev> <583660.patch.914ae9ecc179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660#discussion_r4510142335
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      src = "${finalAttrs.src}/optional-dependencies/oidc";
> +      vendorHash = "sha256-0ovOcWxzieEffmrhdC3P5Xh395G629cbfB2GbXgoU8M=";
> +      composerStrictValidation = false;
> +    };
> +    tests = {
> +      inherit (nixosTests) filesender;
> +    };
> +    updateScript = nix-update-script { };

```suggestion
    updateScript = nix-update-script { extraArgs = [ "--subpackage=oidcDeps" ]; };
```
