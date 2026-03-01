From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libpointmatcher: fix boost 1.89 compatibility
Date: Sun, 01 Mar 2026 10:39:36 +0000
Message-ID: <495485.patch.18e9d6ba195b@nixpkgs.nixlore.dev>
In-Reply-To: <495485@nixpkgs.nixlore.dev>
References: <495485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495485/commits/18e9d6ba195bb119fa82c9c634b9d5f414e3f842
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpointmatcher/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/li/libpointmatcher/package.nix b/pkgs/by-name/li/libpointmatcher/package.nix
index 6e45bef0c6cd..aa099a0cd540 100644
--- a/pkgs/by-name/li/libpointmatcher/package.nix
+++ b/pkgs/by-name/li/libpointmatcher/package.nix
@@ -20,6 +20,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OkfWdim0JDKiBx5spYpkMyFrLQP3AMWBVDpzmFwqNFM=";
   };
 
+  # Fix boost 1.89 compatibility
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "find_package(Boost REQUIRED COMPONENTS thread system program_options date_time)" \
+        "find_package(Boost REQUIRED COMPONENTS thread program_options date_time)" \
+      --replace-fail \
+        "find_package(Boost REQUIRED COMPONENTS thread system program_options date_time chrono)" \
+        "find_package(Boost REQUIRED COMPONENTS thread program_options date_time chrono)"
+
+    substituteInPlace libpointmatcherConfig.cmake.in \
+      --replace-fail \
+        "find_package(Boost COMPONENTS thread system program_options date_time REQUIRED)" \
+        "find_package(Boost COMPONENTS thread program_options date_time REQUIRED)" \
+      --replace-fail \
+        "find_package(Boost COMPONENTS thread system program_options date_time chrono REQUIRED)" \
+        "find_package(Boost COMPONENTS thread program_options date_time chrono REQUIRED)"
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     eigen
