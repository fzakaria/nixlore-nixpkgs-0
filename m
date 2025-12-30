From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 11:59:47 +0000
Message-ID: <459230.rc2652859060@nixpkgs.nixlore.dev>
In-Reply-To: <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2652859060
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r opt/tableplus $out/
> +    ln -s $out/tableplus/tableplus $out/bin/tableplus

`opt/tableplus` contains a desktop file and an icon, but this directory structure won't work (eg. it doesn't show up in GNOME). The [desktop entry](https://specifications.freedesktop.org/desktop-entry/latest/file-naming.html) and [icon theme](https://specifications.freedesktop.org/icon-theme/latest/) specifications describe how it should look like.

```suggestion
    substituteInPlace opt/tableplus/tableplus.desktop \
      --replace-fail "Exec=/usr/local/bin/tableplus" "Exec=tableplus" \
      --replace-fail "Icon=/opt/tableplus/resource/image/logo.png" "Icon=tableplus"

    install -Dt $out/bin opt/tableplus/tableplus
    install -Dt $out/share/applications/ opt/tableplus/tableplus.desktop
    install -Dt $out/share/icons/hicolor/256x256/apps/ opt/tableplus/resource/image/tableplus.png
```
