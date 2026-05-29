From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 15:10:54 +0000
Message-ID: <524489.rc3325231484@nixpkgs.nixlore.dev>
In-Reply-To: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3325231484
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    glib-networking
> +    libayatana-appindicator
> +    libsoup_3
> +    openssl
> +    webkitgtk_4_1
> +  ];

```suggestion
  nativeBuildInputs = [
    jq
    nodejs
    pnpmConfigHook
    pnpm_10
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
    copyDesktopItems
    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
    glib-networking
    libayatana-appindicator
    libsoup_3
    openssl
    webkitgtk_4_1
  ];
```
