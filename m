From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Tue, 20 Jan 2026 12:11:39 +0000
Message-ID: <479132.rc2708091860@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2708091860
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    gtk3
> +    libsoup_3
> +    librsvg
> +    libappindicator-gtk3
> +    glib-networking
> +    openssl
> +    webkitgtk_4_1
> +  ];

```suggestion
  buildInputs = lib.optionals stdenv.isLinux (
    [
      dbus
      glib
      gtk3
      libsoup_3
      librsvg
      libappindicator-gtk3
      glib-networking
      openssl
      webkitgtk_4_1
    ]
    ++ gst-libs
  );
```
