From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/38] matrix-commander: migrate to by-name
Date: Mon, 15 Jun 2026 15:01:56 +0000
Message-ID: <531983.patch.23a2251a4fbb@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/23a2251a4fbb361a86f8571514f0d790b52b4096
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-commander/default.nix              | 56 -------------------
 pkgs/by-name/ma/matrix-commander/package.nix  | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
 create mode 100644 pkgs/by-name/ma/matrix-commander/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
deleted file mode 100644
index a31c193028cb..000000000000
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  cacert,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "matrix-commander";
-  version = "8.0.5";
-
-  src = fetchFromGitHub {
-    owner = "8go";
-    repo = "matrix-commander";
-    rev = "v${version}";
-    hash = "sha256-eNgnjErPi5q9yA/2iEg3+CoN2xbopmFOpbgU/7GhoAQ=";
-  };
-
-  pyproject = true;
-
-  postPatch = ''
-    # Dependencies already bundled with Python
-    sed -i \
-      -e '/uuid/d' \
-      -e '/argparse/d' \
-      -e '/asyncio/d' \
-      -e '/datetime/d' \
-      setup.cfg requirements.txt
-  '';
-
-  propagatedBuildInputs = [
-    cacert
-  ]
-  ++ (with python3Packages; [
-    setuptools
-    (matrix-nio.override { withOlm = true; })
-    python-magic
-    markdown
-    pillow
-    aiofiles
-    notify2
-    dbus-python
-    pyxdg
-    python-olm
-    emoji
-  ]);
-
-  meta = {
-    description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
-    mainProgram = "matrix-commander";
-    homepage = "https://github.com/8go/matrix-commander";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.seb314 ];
-  };
-}
diff --git a/pkgs/by-name/ma/matrix-commander/package.nix b/pkgs/by-name/ma/matrix-commander/package.nix
new file mode 100644
index 000000000000..a31c193028cb
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-commander/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  cacert,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "matrix-commander";
+  version = "8.0.5";
+
+  src = fetchFromGitHub {
+    owner = "8go";
+    repo = "matrix-commander";
+    rev = "v${version}";
+    hash = "sha256-eNgnjErPi5q9yA/2iEg3+CoN2xbopmFOpbgU/7GhoAQ=";
+  };
+
+  pyproject = true;
+
+  postPatch = ''
+    # Dependencies already bundled with Python
+    sed -i \
+      -e '/uuid/d' \
+      -e '/argparse/d' \
+      -e '/asyncio/d' \
+      -e '/datetime/d' \
+      setup.cfg requirements.txt
+  '';
+
+  propagatedBuildInputs = [
+    cacert
+  ]
+  ++ (with python3Packages; [
+    setuptools
+    (matrix-nio.override { withOlm = true; })
+    python-magic
+    markdown
+    pillow
+    aiofiles
+    notify2
+    dbus-python
+    pyxdg
+    python-olm
+    emoji
+  ]);
+
+  meta = {
+    description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
+    mainProgram = "matrix-commander";
+    homepage = "https://github.com/8go/matrix-commander";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.seb314 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46aef598745e..51f64e221199 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9312,8 +9312,6 @@ with pkgs;
     shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
   };
 
-  matrix-commander = callPackage ../applications/networking/instant-messengers/matrix-commander { };
-
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
