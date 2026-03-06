From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fokus: init at 2.3.3
Date: Fri, 06 Mar 2026 21:53:53 +0000
Message-ID: <493373.rc2898041870@nixpkgs.nixlore.dev>
In-Reply-To: <493373.rc2893203469@nixpkgs.nixlore.dev>
References: <493373@nixpkgs.nixlore.dev> <493373.rc2893203469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493373#discussion_r2898041870
X-GitHub-Login: Mynacol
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

The last `substituteInPlace` cannot be a replace-fail one in its current form. Then the build fails with:
```
       > Running phase: patchPhase
       > substituteStream() in derivation fokus-2.3.3: ERROR: pattern import\ QtMultimedia doesn't match anything in file 'package/contents/ui/ProgressCircle.qml'
```

Running it with the previous replace-warn, we get:
```
fokus> substituteStream() in derivation fokus-2.3.3: WARNING: pattern import\ QtMultimedia doesn't match anything in file 'package/contents/ui/ProgressCircle.qml'
fokus> substituteStream() in derivation fokus-2.3.3: WARNING: pattern import\ QtMultimedia doesn't match anything in file 'package/contents/ui/configGeneral.qml'
fokus> substituteStream() in derivation fokus-2.3.3: WARNING: pattern import\ QtMultimedia doesn't match anything in file 'package/contents/ui/configTimer.qml'
```

So either we better select the files to change, or accept that some don't match by using replace-warn or replace-quiet.
