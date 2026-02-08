From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Sun, 08 Feb 2026 10:08:36 +0000
Message-ID: <488158.rc2779067239@nixpkgs.nixlore.dev>
In-Reply-To: <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2779067239
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    cargo tauri build --verbose --no-bundle
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 target/release/BMM $out/bin/balatro-mod-manager
> +    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/balatro-mod-manager.png

```suggestion
    for size in 32 128 512; do
      install -Dm644 src-tauri/icons/"$size"x"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/balatro-mod-manager.png
    done
```

Might be good to move all icons since they sometimes don't scale correctly, even if they are just pixel art.
