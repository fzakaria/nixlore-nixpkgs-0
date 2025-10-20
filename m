From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teensy-cmake-macros: fix build with cmake4
Date: Mon, 20 Oct 2025 18:28:43 +0000
Message-ID: <453942.patch.63711753e634@nixpkgs.nixlore.dev>
In-Reply-To: <453942@nixpkgs.nixlore.dev>
References: <453942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453942/commits/63711753e634ced9b7631af90ab2ba57b2e35661
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teensy-cmake-macros/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/teensy-cmake-macros/package.nix b/pkgs/by-name/te/teensy-cmake-macros/package.nix
index 45098cb5ffb5..0461db32c00f 100644
--- a/pkgs/by-name/te/teensy-cmake-macros/package.nix
+++ b/pkgs/by-name/te/teensy-cmake-macros/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "CMake macros for building teensy projects";
     platforms = platforms.all;
