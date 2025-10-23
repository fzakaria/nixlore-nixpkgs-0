From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plistcpp: fix build with cmake4
Date: Thu, 23 Oct 2025 19:19:08 +0000
Message-ID: <455004.patch.1206e28b6965@nixpkgs.nixlore.dev>
In-Reply-To: <455004@nixpkgs.nixlore.dev>
References: <455004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455004/commits/1206e28b69652e18a67fe616bde419463ccae00f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plistcpp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/plistcpp/package.nix b/pkgs/by-name/pl/plistcpp/package.nix
index 4b1aea8d1218..73c4179960b3 100644
--- a/pkgs/by-name/pl/plistcpp/package.nix
+++ b/pkgs/by-name/pl/plistcpp/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation {
 
   postPatch = ''
     sed -i "1i #include <algorithm>" src/Plist.cpp
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   nativeBuildInputs = [
