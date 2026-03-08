From: "aktowns" <aktowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Sun, 08 Mar 2026 16:09:14 +0000
Message-ID: <428353.c4019371029@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-4019371029
X-GitHub-Login: aktowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like current HEAD for plasma-bigscreen fails as it requires the `clock` plasmoid from 6.6, it also now depends on sdl3 and has one more path that needed patching out. i was able to get everything running on unstable and my xbox controller working to navigate the menus with (using flake-parts, can ignore the `let pkgs =` stuff):
```nix
{
  perSystem =
    { inputs', ... }:

    # NOTE: from https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3498917203
    let pkgs = inputs'.nixpkgs-unstable.legacyPackages; in
    {
      packages.plasma-bigscreen = pkgs.kdePackages.mkKdeDerivation {
        pname = "plasma-bigscreen";
        version = "unstable-2026-03-07";

        src = pkgs.fetchFromGitLab {
          domain = "invent.kde.org";
          owner = "plasma";
          repo = "plasma-bigscreen";
          rev = "bd143fea7e386bac1652b8150a3ed3d5ef7cf93c";
          hash = "sha256-y439IX7e0+XqxqFj/4+P5le0hA7DiwA+smDsD0UH/fI=";
        };

        # ACHTUNG: seems to be a pathing issue causing the lint to fail, but running is fine.
        dontQmlLint = true;

        extraNativeBuildInputs = [
          pkgs.pkg-config
        ];

        extraBuildInputs = [
          pkgs.kdePackages.kdeclarative
          pkgs.kdePackages.qtmultimedia
          pkgs.kdePackages.qtwebengine
          pkgs.kdePackages.plasma-nano
          pkgs.kdePackages.plasma-nm
          pkgs.kdePackages.milou
          pkgs.kdePackages.kscreen
          pkgs.kdePackages.kdeconnect-kde
          pkgs.sdl3
        ];

        postPatch = ''
              substituteInPlace bin/plasma-bigscreen-wayland.in \
                --replace-fail @KDE_INSTALL_FULL_LIBEXECDIR@ "${pkgs.kdePackages.plasma-workspace}/libexec"

              substituteInPlace bin/plasma-bigscreen-wayland.desktop.cmake \
                --replace-fail @CMAKE_INSTALL_FULL_LIBEXECDIR@ "${pkgs.kdePackages.plasma-workspace}/libexec"

              # Plasma version numbers are required to match, but we are building an
              # unreleased package against a stable Plasma release.
              substituteInPlace CMakeLists.txt \
                --replace-fail 'set(PROJECT_VERSION "6.5.80")' 'set(PROJECT_VERSION "${pkgs.kdePackages.plasma-workspace.version}")'

              # Fix for Qt 6.10+ which requires explicit find_package of private targets
              # Reference: https://github.com/NixOS/nixpkgs/pull/461599/changes
              substituteInPlace CMakeLists.txt \
                --replace-fail \
                'find_package(Qt6 ''${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS
              Quick
              Core
              Qml
              DBus
              Network
              Multimedia
              WebEngineCore
              WebEngineQuick
              WaylandClient
          )' \
                'find_package(Qt6 ''${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS
              Quick
              Core
              Qml
              QmlPrivate
              DBus
              Network
              Multimedia
              WebEngineCore
              WebEngineQuick
              WaylandClient
          )'
        '';

        preFixup = ''
          wrapQtApp $out/bin/plasma-bigscreen-wayland
        '';

        passthru.providedSessions = [
          "plasma-bigscreen-wayland"
        ];

        meta = {
          license = pkgs.lib.licenses.gpl2Plus;
        };
      };
    };
}
```
and for plasma-remotecontrollers
```nix
{
  perSystem =
    { inputs', ... }:

    # NOTE: from https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3498917203
    # more info in tv.nix nixos config
    let pkgs = inputs'.nixpkgs-unstable.legacyPackages; in
    {
      packages.plasma-remotecontrollers = pkgs.kdePackages.mkKdeDerivation {
        pname = "plasma-remotecontrollers";
        version = "unstable-2026-03-06";

        src = pkgs.fetchFromGitLab {
          domain = "invent.kde.org";
          owner = "plasma-bigscreen";
          repo = "plasma-remotecontrollers";
          rev = "b4f43e8bb588f28a165c0bd42f05dda3c67a62c5";
          hash = "sha256-C/fX0tcpN+gbW1L3FiFQ+5xLWbUZcNJk4LOv7XwvJTw=";
        };

        extraNativeBuildInputs = [
          pkgs.cmake
          pkgs.pkg-config
        ];

        extraBuildInputs = [
          pkgs.kdePackages.kdeclarative
          pkgs.kdePackages.kwayland
          pkgs.kdePackages.qtmultimedia
          pkgs.kdePackages.bluez-qt
          pkgs.kdePackages.qtwebengine
          pkgs.kdePackages.plasma-nano
          pkgs.kdePackages.plasma-nm
          pkgs.kdePackages.milou
          pkgs.kdePackages.kscreen
          pkgs.kdePackages.kdeconnect-kde
          pkgs.sdl3
          pkgs.libevdev
        ];

        postPatch = ''
              # Plasma version numbers are required to match, but we are building an
              # unreleased package against a stable Plasma release.
              substituteInPlace CMakeLists.txt \
                --replace-fail 'set(PROJECT_VERSION "6.4.50")' 'set(PROJECT_VERSION "${pkgs.kdePackages.plasma-workspace.version}")'

              # Fix for Qt 6.10+ which requires explicit find_package of private targets
              # Reference: https://github.com/NixOS/nixpkgs/pull/461599/changes
              substituteInPlace CMakeLists.txt \
                --replace-fail \
                'find_package(Qt6 ''${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS
              Core
              DBus
              Gui
              WaylandClient
          )' \
                'find_package(Qt6 ''${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS
              Core
              Qml
              QmlPrivate
              DBus
              Gui
              WaylandClient
          )'
        '';

        meta = {
          license = pkgs.lib.licenses.gpl2Plus;
        };
      };
    };
}
```
https://github.com/user-attachments/assets/1b9ce375-a431-4179-988d-3b9333739571
