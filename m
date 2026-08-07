From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib25519: update 20241004 -> 20260614
Date: Fri, 07 Aug 2026 14:57:46 +0000
Message-ID: <549931.rc3736657147@nixpkgs.nixlore.dev>
In-Reply-To: <549931.rc3736646691@nixpkgs.nixlore.dev>
References: <549931@nixpkgs.nixlore.dev> <549931.rc3736646691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549931#discussion_r3736657147
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -5,47 +5,65 @@
> [...]
> +    valgrind
>    ];
>  
>    preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      install_name_tool -id "$out/lib/lib25519.1.dylib" "$out/lib/lib25519.1.dylib"
>      for f in $out/bin/*; do
> -      install_name_tool -change "lib25519.1.dylib" "$out/lib/lib25519.1.dylib" "$f"
> +      if [[ "$f" != "$out/bin/lib25519-fulltest" ]]; then

On it, thanks!
