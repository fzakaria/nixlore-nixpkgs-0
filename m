From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:13:18 +0000
Message-ID: <495715.rc2877377803@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877377803
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
> @@ -21,7 +21,8 @@ stdenvNoCC.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
> +    install -Dm644 {README.md,FONTLOG.txt} \
> +      --target-directory=$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}

And here.
