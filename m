From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vors: 3.1.0 -> 5.0.0
Date: Wed, 13 Aug 2025 07:49:42 +0000
Message-ID: <433161.rc2272387617@nixpkgs.nixlore.dev>
In-Reply-To: <433161.patch.c7922c88d408@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev> <433161.patch.c7922c88d408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161#discussion_r2272387617
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
> @@ -36,21 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>      mkdir -p "$out"/bin
> -    cp -f bin/* "$out"/bin
> -    chmod 755 "$out"/bin/*
> +    install -Dm755 "$GOPATH"/bin/client "$out"/bin/vors-client
> +    install -Dm755 "$GOPATH"/bin/keygen "$out"/bin/vors-keygen
> +    install -Dm755 "$GOPATH"/bin/server "$out"/bin/vors-server
> +    install -Dm755 "$GOPATH"/bin/vad "$out"/bin/vors-vad

I'd recommend to use `installBin`:
