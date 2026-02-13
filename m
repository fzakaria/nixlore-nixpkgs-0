From: "Olivier 'reivilibre" <git.oo@emunest.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ntfy-desktop-qt: init at 1.6.0
Date: Fri, 13 Feb 2026 01:14:06 +0000
Message-ID: <489975.patch.bc3bdbc9a136@nixpkgs.nixlore.dev>
In-Reply-To: <489975@nixpkgs.nixlore.dev>
References: <489975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489975/commits/bc3bdbc9a13690c429c74b5b1cf1e76168a1e743
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Olivier 'reivilibre <git.oo@emunest.net>
---
 pkgs/by-name/nt/ntfy-desktop-qt/package.nix | 63 +++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntfy-desktop-qt/package.nix

diff --git a/pkgs/by-name/nt/ntfy-desktop-qt/package.nix b/pkgs/by-name/nt/ntfy-desktop-qt/package.nix
new file mode 100644
index 000000000000..386d35f8397e
--- /dev/null
+++ b/pkgs/by-name/nt/ntfy-desktop-qt/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  curl,
+  nlohmann_json,
+  kdePackages,
+  emojicpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  # There are several projects called Ntfy Desktop
+  # https://docs.ntfy.sh/integrations/#clis-guis
+  # So disambiguate this one as using the Qt toolkit.
+  # At the time of writing, the other options are GTK or Electron.
+  pname = "ntfy-desktop-qt";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "emmaexe";
+    repo = "ntfyDesktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DUOoMAKvnKtM6Y8rW84mqcKaqc2OzO+H6YHaFO3bf4Q=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    curl
+    emojicpp
+    nlohmann_json
+    kdePackages.kcoreaddons
+    kdePackages.ki18n
+    kdePackages.knotifications
+    kdePackages.kxmlgui
+    kdePackages.qtbase
+  ];
+
+  cmakeFlags = [
+    # Avoids use of CPM, instead using our provided packages for emojicpp
+    # and nlohmann_json
+    # https://github.com/emmaexe/ntfyDesktop/blob/dee9bbe7663bd7a74f018089b2f57393662a7f09/CMakeLists.txt#L33-L34
+    "-DND_BUILD_TYPE=Flatpak"
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "A desktop client for the ntfy.sh push notification system, built with the Qt framework";
+    homepage = "https://github.com/emmaexe/ntfyDesktop";
+    changelog = "https://github.com/emmaexe/ntfyDesktop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "ntfyDesktop";
+    platforms = lib.platforms.linux;
+  };
+})
