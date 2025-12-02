From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-3-20240625 -> 1.9.3-20250402
Date: Tue, 02 Dec 2025 15:36:05 +0000
Message-ID: <464270.rc2581723689@nixpkgs.nixlore.dev>
In-Reply-To: <464270.patch.ad363bafd4b1@nixpkgs.nixlore.dev>
References: <464270@nixpkgs.nixlore.dev> <464270.patch.ad363bafd4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464270#discussion_r2581723689
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -175,4 +49,124 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +        --set-rpath ${lib.getLib stdenv.cc.cc}/lib
> +    '';
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    installPhase = ''

Please add `runHook` ...
