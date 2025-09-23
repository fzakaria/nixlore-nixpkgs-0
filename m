From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kurve: 0.4.0 -> 2.0.0
Date: Tue, 23 Sep 2025 13:32:09 +0000
Message-ID: <445538.rc2372354801@nixpkgs.nixlore.dev>
In-Reply-To: <445538.patch.e5a57a40cd10@nixpkgs.nixlore.dev>
References: <445538@nixpkgs.nixlore.dev> <445538.patch.e5a57a40cd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445538#discussion_r2372354801
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kurve/package.nix b/pkgs/by-name/ku/kurve/package.nix
> @@ -13,21 +13,21 @@ let
> [...]
>      runHook preInstall
>  
>      # Substitute Qt Websocket paths in QML files to ensure they work with Nix
> -    substituteInPlace package/contents/ui/components/ProcessMonitorFallback.qml --replace-fail "import QtWebSockets 1.9" "import \"file:${qt6.qtwebsockets}/lib/qt-6/qml/QtWebSockets\""
> +    substituteInPlace package/contents/ui/components/ProcessMonitorFallback.qml --replace-fail "import QtWebSockets" "import \"file:${qt6.qtwebsockets}/lib/qt-6/qml/QtWebSockets\""
>  
>      # Set cava path so it gets discovered by nix as runtime dependency
>      substituteInPlace package/contents/ui/Cava.qml --replace-fail "cava" "${cava}/bin/cava"

```nix
    substituteInPlace package/contents/ui/Cava.qml --replace-fail "cava -p" "${cava}/bin/cava -p"
```
