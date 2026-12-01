From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Tue, 01 Dec 2026 08:33:01 +0000
Message-ID: <583005.rc4751249922@nixpkgs.nixlore.dev>
In-Reply-To: <583005.rc4744816565@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.rc4744816565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4751249922
X-GitHub-Login: iopq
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

I'm a bit confused, are you actually talking about the lines that remove -static? Or the installPhase
