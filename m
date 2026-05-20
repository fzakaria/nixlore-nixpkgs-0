From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] siyuan: support darwin
Date: Wed, 20 May 2026 08:13:27 +0000
Message-ID: <521546.rc3272272160@nixpkgs.nixlore.dev>
In-Reply-To: <521546.rc3272238194@nixpkgs.nixlore.dev>
References: <521546@nixpkgs.nixlore.dev> <521546.rc3272238194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521546#discussion_r3272272160
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -114,26 +115,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
> +  ''
> +  + lib.optionalString isDarwin ''
> +    mkdir -p $out/Applications $out/bin
> +
> +    cp -R build/mac*/*.app $out/Applications/SiYuan.app
>  
> +    ln -s "$out/Applications/SiYuan.app/Contents/MacOS/SiYuan" "$out/bin/siyuan"

Ah, I didn’t test it beforehand, and it’s failing for me too. This may be because the darwin bundle assumes certain preset paths
