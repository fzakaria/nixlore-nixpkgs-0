From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix overrideAttrs working as expect with hash
Date: Sat, 08 Nov 2025 06:18:57 +0000
Message-ID: <459487.rc2506313245@nixpkgs.nixlore.dev>
In-Reply-To: <459487.patch.f722841e75d2@nixpkgs.nixlore.dev>
References: <459487@nixpkgs.nixlore.dev> <459487.patch.f722841e75d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459487#discussion_r2506313245
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -200,17 +200,17 @@ lib.extendMkDerivation {
> [...]
> -            outputHash = sha256;
> +            outputHash = finalAttrs.sha256;
>            }
>          else if sha1 != "" then
>            {
>              outputHashAlgo = "sha1";
> -            outputHash = sha1;
> +            outputHash = finalAttrs.sha1;

```suggestion
            outputHash = sha1;
```
