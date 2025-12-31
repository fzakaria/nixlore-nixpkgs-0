From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:14:20 +0000
Message-ID: <474000.rc2655850090@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655850090
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin Starfox64Recompiled
> +    install -Dm644 -t $out/share ../recompcontrollerdb.txt
> +    install -Dm644 ../icons/512.png $out/share/icons/hicolor/scalable/apps/Starfox64Recompiled.png

`scalable` is for SVGs
```suggestion
    install -Dm644 ../icons/512.png $out/share/icons/hicolor/512x512/apps/Starfox64Recompiled.png
```
