From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: 1.0.0.4080 -> 1.1.0.6085
Date: Sun, 10 May 2026 15:31:55 +0000
Message-ID: <518550.rc3215075643@nixpkgs.nixlore.dev>
In-Reply-To: <518550.patch.e225d305a76e@nixpkgs.nixlore.dev>
References: <518550@nixpkgs.nixlore.dev> <518550.patch.e225d305a76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518550#discussion_r3215075643
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
> @@ -82,9 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/clonehero.png"
>      install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"
>  
> -    mkdir -p "$doc/share/doc/clonehero"
> -    cp -r CLONE_HERO_MANUAL.{pdf,txt} Custom EULA.txt THIRDPARTY.txt "$doc/share/doc/clonehero"
> -
>      runHook postInstall

> I don't like installing the new GameAssembly.so dependency into $out/bin but it seems like it has to load from the same directory as clonehero.

What about something like this:

```suggestion
    install -Dm755 clonehero "$out/libexec/clonehero/clonehero"
    install -Dm644 GameAssembly.so "$out/lib/clonehero/GameAssembly.so"
    install -Dm644 UnityPlayer.so "$out/lib/clonehero/UnityPlayer.so"

    mkdir -p "$out/share"
    cp -r clonehero_Data "$out/share/clonehero"
    install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"

    mkdir -p "$out/bin" "$out/share/icons/hicolor/128x128/apps"
    ln -s "$out/libexec/clonehero/clonehero" "$out/bin/clonehero"
    ln -s "$out/lib/clonehero/GameAssembly.so" "$out/libexec/clonehero"
    ln -s "$out/share/clonehero" "$out/libexec/clonehero/clonehero_Data"
    ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/clonehero.png"

    runHook postInstall
```

This would allow us to keep `$out/bin` directory clean of `GameAssembly.so` & `clonehero_Data`. Also,  moving the libraries to `$out/lib` would better match FHS (libexec is intended for private executables).
