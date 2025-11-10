From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Mon, 10 Nov 2025 21:37:07 +0000
Message-ID: <459872.rc2512045017@nixpkgs.nixlore.dev>
In-Reply-To: <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2512045017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +      substituteInPlace $out/share/applications/rovium.desktop \
> +        --replace-fail "/opt/Rovium/rovium" "$out/bin/rovium"
> +    fi
> +
> +    if [ -d usr/share/icons/hicolor/512x512/apps ]; then
> +      cp usr/share/icons/hicolor/512x512/apps/* $out/share/icons/hicolor/512x512/apps/ || true
> +    fi
> +

```suggestion

    substituteInPlace usr/share/applications/rovium.desktop \
      --replace-fail "/opt/Rovium/rovium" "$out/bin/rovium"

    install -D --mode=644 usr/share/applications/rovium.desktop \
      --target-directory=$out/share/applications

    install -D --mode=644 usr/share/icons/hicolor/512x512/apps/rovium.png \
      --target-directory $out/share/icons/hicolor/512x512/apps

    cp --recursive opt $out

    makeWrapper $out/opt/Rovium/rovium $out/bin/rovium \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
      --set ELECTRON_ENABLE_LOGGING 0 \
      --set ELECTRON_NO_UPDATER 1 \
      --set DBUS_SESSION_BUS_ADDRESS "unix:path=/run/user/\$(id -u)/bus" \
      --add-flags "--no-sandbox" \
      --add-flags "--ozone-platform=x11" \
      --add-flags "--disable-update" \
      --add-flags "--disable-component-update" \
      --add-flags "--disable-breakpad" \
      --add-flags "--disable-background-networking" \
      --add-flags "--enable-features=UseOzonePlatform"

```

Cleanup (opinionated, non-blocking)
