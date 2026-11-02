From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Mon, 02 Nov 2026 00:05:36 +0000
Message-ID: <568954.rc4437926941@nixpkgs.nixlore.dev>
In-Reply-To: <568954.patch.aa9cda995010@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev> <568954.patch.aa9cda995010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954#discussion_r4437926941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
> @@ -34,6 +34,13 @@ let
>  
>            # Account for divergences with the main `tokenizers` derivation:
>            postPatch = "";
> +          # datasets>=5 is incompatible with huggingface-hub_0
> +          nativeCheckInputs = builtins.filter (p: (p.pname or "") != "datasets") oldAttrs.nativeCheckInputs;

```suggestion
          nativeCheckInputs = builtins.filter (p: p.pname or "" != "datasets") oldAttrs.nativeCheckInputs;
```
