From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Wed, 09 Sep 2026 09:47:07 +0000
Message-ID: <561242.rc3966952474@nixpkgs.nixlore.dev>
In-Reply-To: <561242.patch.315b3cde54ae@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.patch.315b3cde54ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r3966952474
X-GitHub-Login: flokli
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

This is a bit of a smell. Just because a module sets something in `nativeBuildInputs` doesn't mean it wants to use different build hooks.

For example, it could want `protoc` in `$PATH` during build, while still using the regular build system.
Can you instead make it possible to set this from the nginx-otel expression?
