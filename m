From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libnest2d: fix build with cmake4
Date: Tue, 04 Nov 2025 16:00:02 +0000
Message-ID: <458513.patch.dba1d9d41f00@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513/commits/dba1d9d41f0013ab2e006930119ec35b3826fb9b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnest2d/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libnest2d/package.nix b/pkgs/by-name/li/libnest2d/package.nix
index 88906caac71e..cd583bdc7d2c 100644
--- a/pkgs/by-name/li/libnest2d/package.nix
+++ b/pkgs/by-name/li/libnest2d/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace {,examples/}CMakeLists.txt \
       --replace "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 14)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+
   '';
 
   propagatedBuildInputs = [
