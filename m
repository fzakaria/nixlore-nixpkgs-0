From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] transmission_3: fix build with cmake 4
Date: Fri, 03 Oct 2025 07:59:11 +0000
Message-ID: <448168.patch.9d237a95f1b8@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/9d237a95f1b8d5747f61d42e8c4d4756aa2978f3
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_3/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/transmission_3/package.nix b/pkgs/by-name/tr/transmission_3/package.nix
index 00cd2c3bd699..3c7947d9c24b 100644
--- a/pkgs/by-name/tr/transmission_3/package.nix
+++ b/pkgs/by-name/tr/transmission_3/package.nix
@@ -51,6 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./transmission-3.00-miniupnpc-2.2.8.patch
   ];
 
+  # Compatibility with CMake < 3.5 has been removed from CMake.
+  postPatch = ''
+    substituteInPlace \
+      CMakeLists.txt \
+      --replace-fail \
+        "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" \
+        "cmake_minimum_required(VERSION 3.5)"
+  '';
+
   outputs = [
     "out"
     "apparmor"
