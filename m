From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Mon, 21 Sep 2026 08:29:40 +0000
Message-ID: <561242.rc4060406491@nixpkgs.nixlore.dev>
In-Reply-To: <561242.rc3966952474@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.rc3966952474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r4060406491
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

I feel like this would be a valid usecase for `overrideAttrs` in-tree. So I guess we could do something like

```nix
mkNginxPlugin {
  passthru.forNginx = oldAttrs: finalAttrs: {
    dontUseCmakeConfigure = true;
    buildInputs = oldAttrs.buildInputs ++ [ foo ];
  };
}
```

And then

```nix
let
  nginx = stdenv.mkDerivation { ... };
in
lib.foldl (nginx: plugin: nginx.overrideAttrs plugin.forNginx) nginx modules
```

Thoughts?
