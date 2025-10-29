From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] fulcrum: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:01 +0000
Message-ID: <456661.patch.39fbd3a86028@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/39fbd3a8602857e0ef7ab26f3197b3f49869ee27
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/fulcrum/default.nix           | 48 -------------------
 pkgs/by-name/fu/fulcrum/package.nix           | 47 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/fulcrum/default.nix
 create mode 100644 pkgs/by-name/fu/fulcrum/package.nix

diff --git a/pkgs/applications/blockchains/fulcrum/default.nix b/pkgs/applications/blockchains/fulcrum/default.nix
deleted file mode 100644
index 5118f7880721..000000000000
--- a/pkgs/applications/blockchains/fulcrum/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  python3,
-  qtbase,
-  rocksdb_7_10,
-  zeromq,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fulcrum";
-  version = "1.12.0.1";
-
-  src = fetchFromGitHub {
-    owner = "cculianu";
-    repo = "Fulcrum";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/RlvbZ6/f0Jxj6oCeHjGWqlktvtNUNczOXi2/wYw2LQ=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-  ];
-
-  buildInputs = [
-    python3
-    qtbase
-    rocksdb_7_10
-    zeromq
-  ];
-
-  dontWrapQtApps = true; # no GUI
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Fast & nimble SPV server for Bitcoin Cash & Bitcoin BTC";
-    homepage = "https://github.com/cculianu/Fulcrum";
-    maintainers = with lib.maintainers; [ prusnak ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/fu/fulcrum/package.nix b/pkgs/by-name/fu/fulcrum/package.nix
new file mode 100644
index 000000000000..1bfafa575639
--- /dev/null
+++ b/pkgs/by-name/fu/fulcrum/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  rocksdb_7_10,
+  zeromq,
+  nix-update-script,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fulcrum";
+  version = "1.12.0.1";
+
+  src = fetchFromGitHub {
+    owner = "cculianu";
+    repo = "Fulcrum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/RlvbZ6/f0Jxj6oCeHjGWqlktvtNUNczOXi2/wYw2LQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+  ];
+
+  buildInputs = [
+    python3
+    libsForQt5.qtbase
+    rocksdb_7_10
+    zeromq
+  ];
+
+  dontWrapQtApps = true; # no GUI
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast & nimble SPV server for Bitcoin Cash & Bitcoin BTC";
+    homepage = "https://github.com/cculianu/Fulcrum";
+    maintainers = with lib.maintainers; [ prusnak ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c8399ed26be..19909903643e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12968,8 +12968,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  fulcrum = libsForQt5.callPackage ../applications/blockchains/fulcrum { };
-
   gridcoin-research = libsForQt5.callPackage ../applications/blockchains/gridcoin-research {
     boost = boost179;
   };
