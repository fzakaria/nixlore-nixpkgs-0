From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] codecserver: move to by-name/
Date: Sat, 14 Feb 2026 06:59:50 +0000
Message-ID: <490317.patch.c60e0ba6a1b7@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/c60e0ba6a1b7af17e82e001fa94c50c6d4e6cf98
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/codecserver/default.nix             | 46 -------------------
 pkgs/by-name/co/codecserver/package.nix       | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/audio/codecserver/default.nix
 create mode 100644 pkgs/by-name/co/codecserver/package.nix

diff --git a/pkgs/applications/audio/codecserver/default.nix b/pkgs/applications/audio/codecserver/default.nix
deleted file mode 100644
index ce95575b0fd3..000000000000
--- a/pkgs/applications/audio/codecserver/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  udev,
-  protobuf,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "codecserver";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "jketterl";
-    repo = "codecserver";
-    rev = finalAttrs.version;
-    sha256 = "sha256-JzaVBFl3JsFNDm4gy1qOKA9uAjUjNeMiI39l5gfH0aE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    udev
-  ];
-
-  propagatedBuildInputs = [ protobuf ];
-
-  postFixup = ''
-    substituteInPlace "$out"/lib/pkgconfig/codecserver.pc \
-      --replace-fail '=''${prefix}//' '=/' \
-      --replace-fail '=''${exec_prefix}//' '=/'
-  '';
-
-  meta = {
-    homepage = "https://github.com/jketterl/codecserver";
-    description = "Modular audio codec server";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-    mainProgram = "codecserver";
-  };
-})
diff --git a/pkgs/by-name/co/codecserver/package.nix b/pkgs/by-name/co/codecserver/package.nix
new file mode 100644
index 000000000000..54f284bebfd7
--- /dev/null
+++ b/pkgs/by-name/co/codecserver/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  udev,
+  protobuf_21,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "codecserver";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jketterl";
+    repo = "codecserver";
+    tag = finalAttrs.version;
+    hash = "sha256-JzaVBFl3JsFNDm4gy1qOKA9uAjUjNeMiI39l5gfH0aE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  propagatedBuildInputs = [ protobuf_21 ];
+
+  postFixup = ''
+    substituteInPlace "$out"/lib/pkgconfig/codecserver.pc \
+      --replace-fail '=''${prefix}//' '=/' \
+      --replace-fail '=''${exec_prefix}//' '=/'
+  '';
+
+  meta = {
+    homepage = "https://github.com/jketterl/codecserver";
+    description = "Modular audio codec server";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    mainProgram = "codecserver";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a4e11f44a39..2c1855d358d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6268,10 +6268,6 @@ with pkgs;
 
   clucene-core = clucene-core_2;
 
-  codecserver = callPackage ../applications/audio/codecserver {
-    protobuf = protobuf_21;
-  };
-
   inherit (cosmopolitan) cosmocc;
 
   ustream-ssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = openssl; };
