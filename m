From: "jonstacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sprite: 0.0.1-rc48 -> 2026-10-20-hotfix.1
Date: Thu, 29 Oct 2026 15:15:43 +0000
Message-ID: <576253.rc4414177250@nixpkgs.nixlore.dev>
In-Reply-To: <576253.rc4402641928@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev> <576253.rc4402641928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253#discussion_r4414177250
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
> @@ -9,28 +9,28 @@
> [...]
> +  dontUnpack = true;
>  
>    nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    install -m 755 sprite $out/bin/
> +    install -m 755 $src $out/bin/sprite

The old release was a `.tar.gz` that unpacked to a file named `sprite`. The new [manifest.json](https://sprites.dev/dl/client/2026-10-20-hotfix.1/manifest.json) contains links directly to the binaries. Keeping the `$out/bin/` would install it as `$out/bin/<hash>-sprite-linux-x86_64` I believe.
