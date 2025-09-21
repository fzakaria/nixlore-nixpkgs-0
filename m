From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] libre-graph-api-cpp-qt-client: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:32:03 +0000
Message-ID: <444862.patch.daa1259c793c@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/daa1259c793c7c0f09d64f5eb94d351fe2d85f39
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
index caff75ff35b1..3bed42f3d324 100644
--- a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
+++ b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "${src.name}/client";
 
+  # cmake 4 compatibility
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.4)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qt6.qtbase ];
   dontWrapQtApps = true;
