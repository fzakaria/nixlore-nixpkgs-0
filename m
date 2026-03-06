From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fokus: init at 2.3.3
Date: Fri, 06 Mar 2026 01:14:55 +0000
Message-ID: <493373.rc2893203469@nixpkgs.nixlore.dev>
In-Reply-To: <493373.patch.9cccb7cdf2ad@nixpkgs.nixlore.dev>
References: <493373@nixpkgs.nixlore.dev> <493373.patch.9cccb7cdf2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493373#discussion_r2893203469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fokus/package.nix b/pkgs/by-name/fo/fokus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace package/contents/config/main.xml \
> +      --replace-warn "/usr/share/sounds" "${kdePackages.ocean-sound-theme}/share/sounds"
> +
> +    substituteInPlace package/contents/ui/configNotifications.qml \
> +      --replace-warn "/usr/share/sounds" "${kdePackages.ocean-sound-theme}/share/sounds"
> +
> +    substituteInPlace package/contents/ui/*.qml \
> +      --replace-warn 'import QtMultimedia' 'import "file://${kdePackages.qtmultimedia}/lib/qt-6/qml/QtMultimedia"'

```suggestion
    substituteInPlace package/contents/config/main.xml package/contents/ui/configNotifications.qml \
      --replace-fail "/usr/share/sounds" "${kdePackages.ocean-sound-theme}/share/sounds"

    substituteInPlace package/contents/ui/*.qml \
      --replace-fail 'import QtMultimedia' 'import "file://${kdePackages.qtmultimedia}/lib/qt-6/qml/QtMultimedia"'
```
