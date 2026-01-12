From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Mon, 12 Jan 2026 15:34:44 +0000
Message-ID: <437318.rc2682800317@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2682800317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -65,27 +66,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    install -m444 -D scribbleres/Intro.svg $out/opt/
> -    install -m444 -D scribbleres/fonts/DroidSansFallback.ttf $out/opt/
> -    ln -s ${roboto}/share/fonts/truetype/Roboto-Regular.ttf $out/opt/Roboto-Regular.ttf
> +    mkdir -p $out/{bin,opt/Write}
> +    install -Dm755 syncscribble/Release/Write -t $out/opt/Write
> +    install -Dm644 scribbleres/Intro.svg -t $out/opt/Write
> +    install -Dm644 scribbleres/fonts/DroidSansFallback.ttf -t $out/opt/Write
> +    install -Dm644 ${roboto}/share/fonts/truetype/Roboto-Regular.ttf -t $out/opt/Write

see below.
