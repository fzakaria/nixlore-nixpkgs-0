From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-configurator: drop
Date: Wed, 29 Jul 2026 00:05:19 +0000
Message-ID: <546884.patch.56082dad28a3@nixpkgs.nixlore.dev>
In-Reply-To: <546884@nixpkgs.nixlore.dev>
References: <546884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546884/commits/56082dad28a337a9dade0b38afe50166f51d03d8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/coreboot-configurator/package.nix      | 70 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/co/coreboot-configurator/package.nix

diff --git a/pkgs/by-name/co/coreboot-configurator/package.nix b/pkgs/by-name/co/coreboot-configurator/package.nix
deleted file mode 100644
index 9b21e86c9c34..000000000000
--- a/pkgs/by-name/co/coreboot-configurator/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  inkscape,
-  meson,
-  ninja,
-  # We will resolve pkexec from the path because it has a setuid wrapper on
-  # NixOS meaning that we cannot just use the path from the nix store.
-  # Using the path to the wrapper here would make the package incompatible
-  # with non-NixOS systems.
-  pkexecPath ? "pkexec",
-  pkg-config,
-  yaml-cpp,
-  nvramtool,
-  systemd,
-  libsForQt5,
-}:
-
-stdenv.mkDerivation {
-  pname = "coreboot-configurator";
-  version = "unstable-2023-01-17";
-
-  src = fetchFromGitHub {
-    owner = "StarLabsLtd";
-    repo = "coreboot-configurator";
-    rev = "944b575dc873c78627c352f9c1a1493981431a58";
-    sha256 = "sha256-ReWQNzeoyTF66hVnevf6Kkrnt0/PqRHd3oyyPYtx+0M=";
-  };
-
-  nativeBuildInputs = [
-    inkscape
-    meson
-    ninja
-    pkg-config
-    libsForQt5.wrapQtAppsHook
-  ];
-  buildInputs = [
-    yaml-cpp
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-  ];
-
-  postPatch = ''
-    substituteInPlace src/application/*.cpp \
-      --replace '/usr/bin/pkexec' '${pkexecPath}' \
-      --replace '/usr/bin/systemctl' '${lib.getBin systemd}/systemctl' \
-      --replace '/usr/sbin/nvramtool' '${lib.getExe nvramtool}'
-
-    substituteInPlace src/resources/org.coreboot.nvramtool.policy \
-      --replace '/usr/sbin/nvramtool' '${lib.getExe nvramtool}'
-
-    substituteInPlace src/resources/org.coreboot.reboot.policy \
-      --replace '/usr/sbin/reboot' '${lib.getBin systemd}/reboot'
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/share/applications/coreboot-configurator.desktop \
-      --replace '/usr/bin/coreboot-configurator' 'coreboot-configurator'
-  '';
-
-  meta = {
-    description = "Simple GUI to change settings in Coreboot's CBFS";
-    homepage = "https://support.starlabs.systems/kb/guides/coreboot-configurator";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ danth ];
-    mainProgram = "coreboot-configurator";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0907c097a256..ba71f8085a55 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -586,6 +586,7 @@ mapAliases {
   copilot-language-server-fhs = warnAlias "The package set `copilot-language-server-fhs` has been renamed to `copilot-language-server`." copilot-language-server; # Added 2025-09-07
   copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
+  coreboot-configurator = throw "'coreboot-configurator' has been removed because it was discontinued.  All settings are now found in BIOS."; # Added 2026-07-28
   corepack_20 = nodejs_20;
   corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.override { nodejs-slim = pkgs.nodejs-slim_latest; }' instead"; # Added 2025-10-25
   coreth = throw "'coreth' has been moved to 'avalanchego' by upstream"; # Added 2026-01-15
