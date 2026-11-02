From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 02 Nov 2026 22:14:51 +0000
Message-ID: <576986.rc4448424737@nixpkgs.nixlore.dev>
In-Reply-To: <576986.patch.5b4d2f4cac40@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev> <576986.patch.5b4d2f4cac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#discussion_r4448424737
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-rules-dat/package.nix b/pkgs/by-name/xr/xray-rules-dat/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = null;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm444 ${finalAttrs.passthru.geoipLiteDat} $out/share/xray/geoip.dat
> +    install -Dm444 ${finalAttrs.passthru.geositeDat} $out/share/xray/geosite.dat

if we use symlinks instead of copies we could avoid redundant data in the cache
