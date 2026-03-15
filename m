From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 15 Mar 2026 17:42:33 +0000
Message-ID: <497090.rc2937064111@nixpkgs.nixlore.dev>
In-Reply-To: <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2937064111
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "DO_USERDIRS=1"
> +    "USE_CODEC_OPUS=0"
> +  ];
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    substituteInPlace Makefile --replace-fail "/usr/local/games/quake" "$out/bin/qss-m"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 quakespasm $out/bin/qss-m
    install -Dm644 ../Misc/QuakeSpasm_512.png $out/share/icons/hicolor/512x512/apps/qss-m.png
    runHook postInstall
  '';
```
