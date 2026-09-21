From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Mon, 21 Sep 2026 12:55:34 +0000
Message-ID: <561242.rc4062294565@nixpkgs.nixlore.dev>
In-Reply-To: <561242.rc3966952474@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.rc3966952474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r4062294565
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -204,6 +205,10 @@ stdenv.mkDerivation {
>    }
>    // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
>      CONFIG_BIG_ENDIAN = if stdenv.hostPlatform.isBigEndian then "y" else "n";
> +  }
> +  // lib.optionalAttrs (mapModules "nativeBuildInputs" != [ ]) {
> +    # cmake's setup hook would replace nginx's configurePhase.
> +    dontUseCmakeConfigure = true;

Looks fine, applied.
