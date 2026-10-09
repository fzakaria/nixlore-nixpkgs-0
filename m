From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Fri, 09 Oct 2026 15:33:17 +0000
Message-ID: <572121.rc4231811929@nixpkgs.nixlore.dev>
In-Reply-To: <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
References: <572121@nixpkgs.nixlore.dev> <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121#discussion_r4231811929
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    install -Dm644 packaging/linux/ai.storyteller.gridcraft.desktop -t $out/share/applications
> +    install -Dm644 packaging/linux/ai.storyteller.gridcraft.mime.xml $out/share/mime/packages/ai.storyteller.gridcraft.xml
> +    mkdir -p $out/share/icons
> +    cp -R assets/app-icon/hicolor $out/share/icons/
> +  '';

can you use makeDesktopItem like @Skyb0rg007 suggested in another related pr
