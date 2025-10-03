From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] imgbrd-grabber: fix build with CMake 4
Date: Fri, 03 Oct 2025 07:58:30 +0000
Message-ID: <448168.patch.a85ec3bdf67f@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/a85ec3bdf67fb7bba3912ce9121b77cca82d2e69
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../im/imgbrd-grabber/cmake4-compat.patch     | 20 +++++++++++++++++++
 pkgs/by-name/im/imgbrd-grabber/package.nix    |  2 +-
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/im/imgbrd-grabber/cmake4-compat.patch

diff --git a/pkgs/by-name/im/imgbrd-grabber/cmake4-compat.patch b/pkgs/by-name/im/imgbrd-grabber/cmake4-compat.patch
new file mode 100644
index 000000000000..7ca7f44132db
--- /dev/null
+++ b/pkgs/by-name/im/imgbrd-grabber/cmake4-compat.patch
@@ -0,0 +1,20 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.2)
++cmake_minimum_required(VERSION 3.10)
+
+ project(Grabber)
+
+diff --git a/lib/vendor/lexbor/CMakeLists.txt b/lib/vendor/lexbor/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/lib/vendor/lexbor/CMakeLists.txt
++++ b/lib/vendor/lexbor/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.10)
+
+ project(lexbor C)
+
diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
index 4848228f2c95..c14517acb473 100644
--- a/pkgs/by-name/im/imgbrd-grabber/package.nix
+++ b/pkgs/by-name/im/imgbrd-grabber/package.nix
@@ -59,10 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-for-qt6.patch
+    ./cmake4-compat.patch
   ];
 
   postPatch = ''
-
     # ensure the script uses the rsync package from nixpkgs
     substituteInPlace ../scripts/package.sh --replace-fail "rsync" "${lib.getExe rsync}"
 
