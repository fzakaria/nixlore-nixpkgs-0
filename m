From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-pro: init at `9.2.250908`
Date: Fri, 27 Mar 2026 23:09:09 +0000
Message-ID: <504229.c4145838556@nixpkgs.nixlore.dev>
In-Reply-To: <504229@nixpkgs.nixlore.dev>
References: <504229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504229#issuecomment-4145838556
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDA ships with its own version of Qt. Putting `qt6.qtbase` and `qt6.qtwayland` into `runtimeDependencies` will certainly cause incompatibilities, since some parts will use the built-in Qt, while others might attempt to load whatever NixOS offers. I had this issue when trying to open the manual on KDE Plasma:

```
kde-open: /nix/store/m64bbyx3ajwq17mv3s1qfv31wi59an7z-ida-pro-9.2.0.250908/opt/libQt6Core.so.6: version `Qt_6.9' not found (required by kde-open)
kde-open: /nix/store/m64bbyx3ajwq17mv3s1qfv31wi59an7z-ida-pro-9.2.0.250908/opt/libQt6Core.so.6: version `Qt_6.9' not found (required by /nix/store/5cl4m1kz0jyhf4ji06qd93awsqk4dg9y-kio-6.18.0/lib/libKF6KIOWidgets.so.6)
kde-open: /nix/store/m64bbyx3ajwq17mv3s1qfv31wi59an7z-ida-pro-9.2.0.250908/opt/libQt6Core.so.6: version `Qt_6.9' not found (required by /nix/store/5cl4m1kz0jyhf4ji06qd93awsqk4dg9y-kio-6.18.0/lib/libKF6KIOGui.so.6)
kde-open: /nix/store/m64bbyx3ajwq17mv3s1qfv31wi59an7z-ida-pro-9.2.0.250908/opt/libQt6Core.so.6: version `Qt_6.9' not found (required by /nix/store/5cl4m1kz0jyhf4ji06qd93awsqk4dg9y-kio-6.18.0/lib/libKF6KIOCore.so.6)
```
Fixed it with:
```
  nativeBuildInputs = [
    makeWrapper
    copyDesktopItems
    autoPatchelfHook
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libQt6WaylandCompositor.so.6"
    "libQt6WlShellIntegration.so.6"
  ];

  buildInputs = [
    libsecret
    gtk3
    pythonForIDA
  ]
  ++ qt6.qtbase.propagatedBuildInputs
  ++ qt6.qtwayland.propagatedBuildInputs;
```
instead of using `runtimeDependencies`.
