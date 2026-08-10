From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Mon, 10 Aug 2026 21:51:48 +0000
Message-ID: <551264.rc3753668937@nixpkgs.nixlore.dev>
In-Reply-To: <551264.patch.67de46094a0b@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev> <551264.patch.67de46094a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#discussion_r3753668937
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -147,7 +203,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = true;
>  
> -  postInstall = ''
> +  installPhase = lib.optionalString stdenv.isDarwin ''
> +    runHook preInstall
> +    mkdir -p $out/Applications $out/bin $out/share

```suggestion
    mkdir -p $out/{Applications,bin,share}
```
