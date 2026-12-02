From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libre-graph-api-cpp-qt-client: switch to opencloud-eu fork
Date: Wed, 02 Dec 2026 15:28:44 +0000
Message-ID: <596671.patch.7e0a5a9216ad@nixpkgs.nixlore.dev>
In-Reply-To: <596671@nixpkgs.nixlore.dev>
References: <596671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596671/commits/7e0a5a9216ad3bb50b4c10451f00cac74a40002f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a lot more maintained than the owncloud one.
---
 .../li/libre-graph-api-cpp-qt-client/package.nix     | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
index f8621c45c410..aa018c5d264a 100644
--- a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
+++ b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
@@ -8,23 +8,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libre-graph-api-cpp-qt-client";
-  version = "1.0.4";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
-    owner = "owncloud";
+    owner = "opencloud-eu";
     repo = "libre-graph-api-cpp-qt-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
+    hash = "sha256-Lskgu+fkHwv7U3Pd3BIefpDWml32gXtBzMhKy4v6+zg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
 
-  # cmake 4 compatibility
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.4)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qt6.qtbase ];
   dontWrapQtApps = true;
