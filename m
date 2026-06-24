From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: refactor
Date: Wed, 24 Jun 2026 11:34:34 +0000
Message-ID: <534898.rc3466742866@nixpkgs.nixlore.dev>
In-Reply-To: <534898.patch.bf6f5d1300af@nixpkgs.nixlore.dev>
References: <534898@nixpkgs.nixlore.dev> <534898.patch.bf6f5d1300af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534898#discussion_r3466742866
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
> @@ -18,11 +19,21 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-RDkttsV4PNOfjWPr4v+uIwdkmXYH83vkYFQQIO3CYGE=";
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper

none blocking but we should prefer the binary wrapper where possible
```suggestion
    makeBinaryWrapper
```
