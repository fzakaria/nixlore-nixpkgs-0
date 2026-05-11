From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/43] matrix-commander: migrate to by-name
Date: Mon, 11 May 2026 22:16:00 +0000
Message-ID: <519173.patch.47a0fea402b7@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/47a0fea402b7392a9db8e82739bbe9a195fb7f37
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-commander/default.nix              | 65 -------------------
 pkgs/by-name/ma/matrix-commander/package.nix  | 54 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 54 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
 create mode 100644 pkgs/by-name/ma/matrix-commander/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
deleted file mode 100644
index 8b435e3f3400..000000000000
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  cacert,
-  setuptools,
-  matrix-nio,
-  python-magic,
-  markdown,
-  pillow,
-  aiofiles,
-  notify2,
-  dbus-python,
-  pyxdg,
-  python-olm,
-  emoji,
-}:
-
-buildPythonApplication rec {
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
-  ];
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
index 000000000000..f71a4224b019
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-commander/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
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
+    python3Packages.setuptools
+    (python3Packages.matrix-nio.override { withOlm = true; })
+    python3Packages.python-magic
+    python3Packages.markdown
+    python3Packages.pillow
+    python3Packages.aiofiles
+    python3Packages.notify2
+    python3Packages.dbus-python
+    python3Packages.pyxdg
+    python3Packages.python-olm
+    python3Packages.emoji
+  ];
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
index 66dcaf582b89..c94b5bcd77f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9598,10 +9598,6 @@ with pkgs;
     shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
   };
 
-  matrix-commander =
-    python3Packages.callPackage ../applications/networking/instant-messengers/matrix-commander
-      { };
-
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
