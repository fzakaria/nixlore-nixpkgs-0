From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] unrar-wrapper: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:16 +0000
Message-ID: <483842.patch.a26f47dd15a4@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/a26f47dd15a42e9a084e86f95094e9274000b495
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/un/unrar-wrapper/package.nix     | 45 +++++++++++++++++++
 pkgs/by-name/un/unrar-wrapper/setup-hook.sh   |  5 +++
 .../tools/archivers/unrar-wrapper/default.nix | 45 -------------------
 .../archivers/unrar-wrapper/setup-hook.sh     |  5 ---
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/un/unrar-wrapper/package.nix
 create mode 100644 pkgs/by-name/un/unrar-wrapper/setup-hook.sh
 delete mode 100644 pkgs/tools/archivers/unrar-wrapper/default.nix
 delete mode 100644 pkgs/tools/archivers/unrar-wrapper/setup-hook.sh

diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
new file mode 100644
index 000000000000..f504d181799d
--- /dev/null
+++ b/pkgs/by-name/un/unrar-wrapper/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  unar,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "unrar-wrapper";
+  version = "1.0.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "openSUSE";
+    repo = "unrar_wrapper";
+    rev = "unrar_wrapper-${version}";
+    sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";
+  };
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ unar ]}"
+  ];
+
+  postFixup = ''
+    ln -s $out/bin/unrar_wrapper $out/bin/unrar
+    rm -rf $out/nix-support/propagated-build-inputs
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    homepage = "https://github.com/openSUSE/unrar_wrapper";
+    description = "Backwards compatibility between unar and unrar";
+    longDescription = ''
+      unrar_wrapper is a wrapper python script that transforms the basic UnRAR commands
+      to unar and lsar calls in order to provide a backwards compatibility.
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ artturin ];
+  };
+}
diff --git a/pkgs/by-name/un/unrar-wrapper/setup-hook.sh b/pkgs/by-name/un/unrar-wrapper/setup-hook.sh
new file mode 100644
index 000000000000..41d6a5cd217b
--- /dev/null
+++ b/pkgs/by-name/un/unrar-wrapper/setup-hook.sh
@@ -0,0 +1,5 @@
+unpackCmdHooks+=(_tryUnrar)
+_tryUnrar() {
+    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
+    unrar x "$curSrc" >/dev/null
+}
diff --git a/pkgs/tools/archivers/unrar-wrapper/default.nix b/pkgs/tools/archivers/unrar-wrapper/default.nix
deleted file mode 100644
index a6b697eb2a5d..000000000000
--- a/pkgs/tools/archivers/unrar-wrapper/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  unar,
-}:
-
-buildPythonApplication rec {
-  pname = "unrar-wrapper";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "openSUSE";
-    repo = "unrar_wrapper";
-    rev = "unrar_wrapper-${version}";
-    sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";
-  };
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [ unar ]}"
-  ];
-
-  postFixup = ''
-    ln -s $out/bin/unrar_wrapper $out/bin/unrar
-    rm -rf $out/nix-support/propagated-build-inputs
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    homepage = "https://github.com/openSUSE/unrar_wrapper";
-    description = "Backwards compatibility between unar and unrar";
-    longDescription = ''
-      unrar_wrapper is a wrapper python script that transforms the basic UnRAR commands
-      to unar and lsar calls in order to provide a backwards compatibility.
-    '';
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ artturin ];
-  };
-}
diff --git a/pkgs/tools/archivers/unrar-wrapper/setup-hook.sh b/pkgs/tools/archivers/unrar-wrapper/setup-hook.sh
deleted file mode 100644
index 41d6a5cd217b..000000000000
--- a/pkgs/tools/archivers/unrar-wrapper/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-unpackCmdHooks+=(_tryUnrar)
-_tryUnrar() {
-    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
-    unrar x "$curSrc" >/dev/null
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6a6ec0a95ba..c531ffb579d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3751,8 +3751,6 @@ with pkgs;
     withRedis = true;
   };
 
-  unrar-wrapper = python3Packages.callPackage ../tools/archivers/unrar-wrapper { };
-
   ugarit = callPackage ../tools/backup/ugarit {
     inherit (chickenPackages_4) eggDerivation fetchegg;
   };
