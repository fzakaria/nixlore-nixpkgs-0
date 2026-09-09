From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Wed, 09 Sep 2026 11:52:52 +0000
Message-ID: <561242.rc3968020102@nixpkgs.nixlore.dev>
In-Reply-To: <561242.rc3966952474@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.rc3966952474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r3968020102
X-GitHub-Login: Ma27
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

Hmm, this also means that we're building nginx-otel in its mkNginxDerivation already and thus we end up building it twice, no?

I'm not too happy about this, but I wonder if we'd need some `nginxDrvAttrs` thing in here actually that is exclusively used to pass additional things to `pkgs.nginx`.

cc @mweinelt for opinions.
