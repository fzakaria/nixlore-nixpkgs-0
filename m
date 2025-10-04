From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qiv: migrate to by-name
Date: Sat, 04 Oct 2025 01:21:49 +0000
Message-ID: <448395.patch.55321d21dd56@nixpkgs.nixlore.dev>
In-Reply-To: <448395@nixpkgs.nixlore.dev>
References: <448395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448395/commits/55321d21dd562c2d562ba9c7165b43e0b4b5fe97
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qiv/default.nix | 46 ----------------------
 pkgs/by-name/qi/qiv/package.nix            | 46 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/graphics/qiv/default.nix
 create mode 100644 pkgs/by-name/qi/qiv/package.nix

diff --git a/pkgs/applications/graphics/qiv/default.nix b/pkgs/applications/graphics/qiv/default.nix
deleted file mode 100644
index 03615b74947d..000000000000
--- a/pkgs/applications/graphics/qiv/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitea,
-  pkg-config,
-  gtk3,
-  file,
-  lcms2,
-  libexif,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qiv";
-  version = "3.0.2";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "ciberandy";
-    repo = "qiv";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-U++ZyJ0cVa5x/1Me7Em1W33jAYe3Q/TfMZgPj71ZaFA=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk3
-    file
-    lcms2
-    libexif
-  ];
-
-  preBuild = ''
-    substituteInPlace Makefile \
-      --replace-fail /usr/local "$out" \
-      --replace-fail /man/ /share/man/ \
-      --replace-fail /share/share/ /share/
-  '';
-
-  meta = {
-    description = "Quick image viewer";
-    homepage = "http://spiegl.de/qiv/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    mainProgram = "qiv";
-  };
-})
diff --git a/pkgs/by-name/qi/qiv/package.nix b/pkgs/by-name/qi/qiv/package.nix
new file mode 100644
index 000000000000..03615b74947d
--- /dev/null
+++ b/pkgs/by-name/qi/qiv/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  pkg-config,
+  gtk3,
+  file,
+  lcms2,
+  libexif,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qiv";
+  version = "3.0.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ciberandy";
+    repo = "qiv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U++ZyJ0cVa5x/1Me7Em1W33jAYe3Q/TfMZgPj71ZaFA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk3
+    file
+    lcms2
+    libexif
+  ];
+
+  preBuild = ''
+    substituteInPlace Makefile \
+      --replace-fail /usr/local "$out" \
+      --replace-fail /man/ /share/man/ \
+      --replace-fail /share/share/ /share/
+  '';
+
+  meta = {
+    description = "Quick image viewer";
+    homepage = "http://spiegl.de/qiv/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "qiv";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a43dbe9fd434..077b81c86b3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12418,8 +12418,6 @@ with pkgs;
 
   pothos = libsForQt5.callPackage ../applications/radio/pothos { };
 
-  qiv = callPackage ../applications/graphics/qiv { };
-
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
   profanity = callPackage ../applications/networking/instant-messengers/profanity (
