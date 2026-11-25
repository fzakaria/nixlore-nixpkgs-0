From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kotatogram-desktop: migrate to by-name
Date: Wed, 25 Nov 2026 22:36:37 +0000
Message-ID: <593325.patch.c778cde4aae8@nixpkgs.nixlore.dev>
In-Reply-To: <593325@nixpkgs.nixlore.dev>
References: <593325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593325/commits/c778cde4aae8328d690e4c241065a3c72aca5a03
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix   | 46 -------------------
 .../by-name/ko/kotatogram-desktop/package.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
 create mode 100644 pkgs/by-name/ko/kotatogram-desktop/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
deleted file mode 100644
index 9c64f305d073..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  telegram-desktop,
-  withWebkit ? true,
-}:
-
-let
-  version = "1.4.9";
-in
-telegram-desktop.override {
-  pname = "kotatogram-desktop";
-  inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
-    pname = "kotatogram-desktop-unwrapped";
-    version = "${version}-unstable-2026-10-06";
-
-    src = fetchFromGitHub {
-      owner = "kotatogram";
-      repo = "kotatogram-desktop";
-      rev = "4561e1a33bb55feb692282d8ae5ba1bf6f7a72f3";
-      hash = "sha256-P+EDqXzRokgBmf6xbu9g/2wgKfUPKps/GQSXUXojlNI=";
-      fetchSubmodules = true;
-    };
-
-    # Find the Swift SDK overlays needed by the translation provider.
-    # Remove after next release
-    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
-
-    meta = {
-      description = "Kotatogram – experimental Telegram Desktop fork";
-      longDescription = ''
-        Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
-
-        It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
-      '';
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.all;
-      homepage = "https://kotatogram.github.io";
-      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
-      maintainers = with lib.maintainers; [ ilya-fedin ];
-      mainProgram = "Kotatogram";
-    };
-  });
-}
diff --git a/pkgs/by-name/ko/kotatogram-desktop/package.nix b/pkgs/by-name/ko/kotatogram-desktop/package.nix
new file mode 100644
index 000000000000..9c64f305d073
--- /dev/null
+++ b/pkgs/by-name/ko/kotatogram-desktop/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  telegram-desktop,
+  withWebkit ? true,
+}:
+
+let
+  version = "1.4.9";
+in
+telegram-desktop.override {
+  pname = "kotatogram-desktop";
+  inherit withWebkit;
+  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
+    pname = "kotatogram-desktop-unwrapped";
+    version = "${version}-unstable-2026-10-06";
+
+    src = fetchFromGitHub {
+      owner = "kotatogram";
+      repo = "kotatogram-desktop";
+      rev = "4561e1a33bb55feb692282d8ae5ba1bf6f7a72f3";
+      hash = "sha256-P+EDqXzRokgBmf6xbu9g/2wgKfUPKps/GQSXUXojlNI=";
+      fetchSubmodules = true;
+    };
+
+    # Find the Swift SDK overlays needed by the translation provider.
+    # Remove after next release
+    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
+
+    meta = {
+      description = "Kotatogram – experimental Telegram Desktop fork";
+      longDescription = ''
+        Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
+
+        It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
+      '';
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.all;
+      homepage = "https://kotatogram.github.io";
+      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
+      maintainers = with lib.maintainers; [ ilya-fedin ];
+      mainProgram = "Kotatogram";
+    };
+  });
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..11a4806282ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8075,10 +8075,6 @@ with pkgs;
     ;
   k3s = k3s_1_36;
 
-  kotatogram-desktop =
-    callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
-      { };
-
   kubectl-convert = kubectl.convert;
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
