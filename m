From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tray icon context menu of Qt 5 apps on KDE
Date: Thu, 19 Mar 2026 11:09:37 +0000
Message-ID: <501275.rc2959336398@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275#discussion_r2959336398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix b/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    homepage = "https://launchpad.net/libdbusmenu-qt";
> +    description = "Provides a Qt implementation of the DBusMenu spec";
> +    maintainers = [ maintainers.ttuegel ];
> +    inherit (qtbase.meta) platforms;
> +    license = licenses.lgpl2;

```suggestion
  meta = {
    homepage = "https://launchpad.net/libdbusmenu-qt";
    description = "Provides a Qt implementation of the DBusMenu spec";
    maintainers = [ lib.maintainers.ttuegel ];
    inherit (qtbase.meta) platforms;
    license = lib.licenses.lgpl2;
```
