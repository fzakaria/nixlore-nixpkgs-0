From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: switch to new repo url
Date: Tue, 03 Nov 2026 16:03:22 +0000
Message-ID: <581694.rc4457194888@nixpkgs.nixlore.dev>
In-Reply-To: <581694.patch.41002da438ca@nixpkgs.nixlore.dev>
References: <581694@nixpkgs.nixlore.dev> <581694.patch.41002da438ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581694#discussion_r4457194888
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davfs2/package.nix b/pkgs/by-name/da/davfs2/package.nix
> @@ -14,13 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://savannah/davfs2/davfs2-${finalAttrs.version}.tar.gz";
> -    sha256 = "sha256-pTaBYetQVWUdfl6BgMFgbaleeMlBtruKkobfeSPPy6k=";
> +  src = fetchFromGitHub {
> +    owner = "alisarctl";
> +    repo = "davfs2";
> +    tag = "rel-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";

```suggestion
    tag = "rel-${lib.replaceString "." "-" finalAttrs.version}";
```
