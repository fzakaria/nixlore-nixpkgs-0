From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Wed, 02 Dec 2026 15:45:57 +0000
Message-ID: <583005.rc4772209977@nixpkgs.nixlore.dev>
In-Reply-To: <583005.rc4744816565@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.rc4744816565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4772209977
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix
> @@ -19,28 +19,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  makeTarget = "all";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 udp2raw "$out/bin/udp2raw"
> +    runHook postInstall
> +  '';

This is fine I think. We do manually install when the build system doesn't
