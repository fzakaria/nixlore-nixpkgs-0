From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:24:35 +0000
Message-ID: <586342.rc4547510644@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542470703@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542470703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547510644
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
>      qt6.qmake
>      qt6.wrapQtAppsHook
>    ];
>  
>    dontUseQmakeConfigure = true;
>  
> -  buildInputs = [ qt6.qtbase ];
> +  buildInputs = [

`qt6.qtwayland` is unnecessary here.

Since Qt 6.10, the Wayland client library and platform plugin live in Qt Base; [Qt’s source confirms this](https://github.com/qt/qtbase/blob/v6.10.0/src/plugins/platforms/wayland/CMakeLists.txt). The separate module supplies compositor functionality, which Veusz does not need.

Nixpkgs 26.05 already use Qt 6.11.2 (Qt 6.12.0 on unstable). For a test, I found `platforms/libqwayland.so` in the `qtbase` dependency and successfully ran the existing executable with `QT_QPA_PLATFORM=wayland`, clearing inherited Qt plugin-path variables. Its wrapper already exposes the required plugin directory. Therefore, adding `qtwayland` produces no difference.
