From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] i3lock-fancy-rapid: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:21 +0000
Message-ID: <491803.patch.a521968c4993@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/a521968c49932574ddb419d69f47ad85611acd9e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/lock-fancy-rapid.nix   | 46 -------------------
 .../by-name/i3/i3lock-fancy-rapid/package.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
 create mode 100644 pkgs/by-name/i3/i3lock-fancy-rapid/package.nix

diff --git a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix b/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
deleted file mode 100644
index 285ffaeb1212..000000000000
--- a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libx11,
-  i3lock,
-}:
-
-stdenv.mkDerivation {
-  pname = "i3lock-fancy-rapid";
-  version = "unstable-2021-04-21";
-
-  src = fetchFromGitHub {
-    owner = "yvbbrjdr";
-    repo = "i3lock-fancy-rapid";
-    rev = "6eeebd4caa177b82fa5010b5e8828cce3f89fb97";
-    hash = "sha256-EoX8ts0yV/zkb4wgEh4P8noU+UraRS4w9pp+76v+Nm0=";
-  };
-
-  buildInputs = [ libx11 ];
-
-  propagatedBuildInputs = [ i3lock ];
-
-  postPatch = ''
-    substituteInPlace i3lock-fancy-rapid.c \
-      --replace '"i3lock"' '"${i3lock}/bin/i3lock"'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D i3lock-fancy-rapid $out/bin/i3lock-fancy-rapid
-    ln -s $out/bin/i3lock-fancy-rapid $out/bin/i3lock
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Faster implementation of i3lock-fancy";
-    homepage = "https://github.com/yvbbrjdr/i3lock-fancy-rapid";
-    maintainers = with lib.maintainers; [ nickhu ];
-    mainProgram = "i3lock-fancy-rapid";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
new file mode 100644
index 000000000000..285ffaeb1212
--- /dev/null
+++ b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libx11,
+  i3lock,
+}:
+
+stdenv.mkDerivation {
+  pname = "i3lock-fancy-rapid";
+  version = "unstable-2021-04-21";
+
+  src = fetchFromGitHub {
+    owner = "yvbbrjdr";
+    repo = "i3lock-fancy-rapid";
+    rev = "6eeebd4caa177b82fa5010b5e8828cce3f89fb97";
+    hash = "sha256-EoX8ts0yV/zkb4wgEh4P8noU+UraRS4w9pp+76v+Nm0=";
+  };
+
+  buildInputs = [ libx11 ];
+
+  propagatedBuildInputs = [ i3lock ];
+
+  postPatch = ''
+    substituteInPlace i3lock-fancy-rapid.c \
+      --replace '"i3lock"' '"${i3lock}/bin/i3lock"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D i3lock-fancy-rapid $out/bin/i3lock-fancy-rapid
+    ln -s $out/bin/i3lock-fancy-rapid $out/bin/i3lock
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Faster implementation of i3lock-fancy";
+    homepage = "https://github.com/yvbbrjdr/i3lock-fancy-rapid";
+    maintainers = with lib.maintainers; [ nickhu ];
+    mainProgram = "i3lock-fancy-rapid";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f431d0b17fd4..6a8822057915 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3lock-fancy-rapid = callPackage ../applications/window-managers/i3/lock-fancy-rapid.nix { };
-
   i3status = callPackage ../applications/window-managers/i3/status.nix { };
 
   i3wsr = callPackage ../applications/window-managers/i3/wsr.nix { };
