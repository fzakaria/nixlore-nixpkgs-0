From: "Minionflo" <git@minionflo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_433: fix for CMake 4
Date: Thu, 16 Oct 2025 11:42:07 +0000
Message-ID: <452562.patch.542bee997f32@nixpkgs.nixlore.dev>
In-Reply-To: <452562@nixpkgs.nixlore.dev>
References: <452562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452562/commits/542bee997f3297d1812e8fce226330acc8a2bf52
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_433/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rt/rtl_433/package.nix b/pkgs/by-name/rt/rtl_433/package.nix
index 6ef7599712ce..59238ee0b166 100644
--- a/pkgs/by-name/rt/rtl_433/package.nix
+++ b/pkgs/by-name/rt/rtl_433/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postPatch = ''
+    substituteInPlace ./CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.6)" \
+      "cmake_minimum_required(VERSION 2.6...3.10)"
+  '';
+
   meta = with lib; {
     description = "Decode traffic from devices that broadcast on 433.9 MHz, 868 MHz, 315 MHz, 345 MHz and 915 MHz";
     homepage = "https://github.com/merbanan/rtl_433";
