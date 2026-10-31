From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toxvpn: upgrade to the latest master, which fixes issues creating the route
Date: Sat, 31 Oct 2026 07:35:32 +0000
Message-ID: <581289.patch.9ea2fbf1569c@nixpkgs.nixlore.dev>
In-Reply-To: <581289@nixpkgs.nixlore.dev>
References: <581289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581289/commits/9ea2fbf1569c319602d186ceeb6ad0732d69430d
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toxvpn/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index cccfb8a30ae3..6ca1a92eeaca 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "toxvpn";
-  version = "0-unstable-2024-08-21";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "cleverca22";
     repo = "toxvpn";
-    rev = "c727451eb871b43855b825ff93dc48fa0d3320b6";
-    sha256 = "sha256-UncU0cpoyy9Z0TCChGmaHpyhW9ctz32gU7n3hgpOEwU=";
+    rev = "300991571421d6bbcbc9786c8e7a479b7b24d82b";
+    sha256 = "sha256-7kJ/vLJ+xYD2A4DaDGrW0NScByU/etINhPhZRRnS6Yw=";
   };
 
   buildInputs = [
@@ -38,11 +38,6 @@ stdenv.mkDerivation {
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DSYSTEMD=1" ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   # https://nodes.tox.chat/json
   postInstall = "cp ${./bootstrap.json} $out/share/toxvpn/bootstrap.json";
 
