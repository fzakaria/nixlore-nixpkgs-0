From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] gamenetworkingsockets: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:41 +0000
Message-ID: <479415.patch.6a569ba8635d@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/6a569ba8635d28c5c01a9eee2eb2b2d5bd8525ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../ga/gamenetworkingsockets/package.nix      | 46 +++++++++++++++++++
 .../gamenetworkingsockets/default.nix         | 44 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ga/gamenetworkingsockets/package.nix
 delete mode 100644 pkgs/development/libraries/gamenetworkingsockets/default.nix

diff --git a/pkgs/by-name/ga/gamenetworkingsockets/package.nix b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
new file mode 100644
index 000000000000..21a4924ff3d8
--- /dev/null
+++ b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  go,
+  protobuf_21,
+  openssl,
+}:
+let
+  protobuf = protobuf_21;
+in
+stdenv.mkDerivation rec {
+  pname = "GameNetworkingSockets";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ValveSoftware";
+    repo = "GameNetworkingSockets";
+    rev = "v${version}";
+    sha256 = "12741wmpvy7mcvqqmjg4a7ph75rwliwgclhk4imjijqf2qkvsphd";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    go
+  ];
+
+  cmakeFlags = [ "-G Ninja" ];
+
+  # tmp home for go
+  preBuild = "export HOME=\"$TMPDIR\"";
+
+  buildInputs = [ protobuf ];
+  propagatedBuildInputs = [ openssl ];
+
+  meta = {
+    description = "GameNetworkingSockets is a basic transport layer for games";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    inherit (src.meta) homepage;
+    maintainers = [ lib.maintainers.sternenseemann ];
+  };
+}
diff --git a/pkgs/development/libraries/gamenetworkingsockets/default.nix b/pkgs/development/libraries/gamenetworkingsockets/default.nix
deleted file mode 100644
index 2cfeeacb61a2..000000000000
--- a/pkgs/development/libraries/gamenetworkingsockets/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  go,
-  protobuf,
-  openssl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "GameNetworkingSockets";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "ValveSoftware";
-    repo = "GameNetworkingSockets";
-    rev = "v${version}";
-    sha256 = "12741wmpvy7mcvqqmjg4a7ph75rwliwgclhk4imjijqf2qkvsphd";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    go
-  ];
-
-  cmakeFlags = [ "-G Ninja" ];
-
-  # tmp home for go
-  preBuild = "export HOME=\"$TMPDIR\"";
-
-  buildInputs = [ protobuf ];
-  propagatedBuildInputs = [ openssl ];
-
-  meta = {
-    description = "GameNetworkingSockets is a basic transport layer for games";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    inherit (src.meta) homepage;
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5933d973461f..695a0f013f1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6785,10 +6785,6 @@ with pkgs;
 
   makeFontsCache = callPackage ../development/libraries/fontconfig/make-fonts-cache.nix { };
 
-  gamenetworkingsockets = callPackage ../development/libraries/gamenetworkingsockets {
-    protobuf = protobuf_21;
-  };
-
   gamt = callPackage ../by-name/am/amtterm/package.nix { withGamt = true; };
 
   gcr = callPackage ../development/libraries/gcr { };
