From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps-web-store-installer: fix build against CMake >= 4.0
Date: Wed, 08 Oct 2025 13:06:44 +0000
Message-ID: <449923.patch.8d0bbd79c750@nixpkgs.nixlore.dev>
In-Reply-To: <449923@nixpkgs.nixlore.dev>
References: <449923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449923/commits/8d0bbd79c750c5eb3e01a6f81f31edef1566f9d4
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-web-store-installer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/linyaps-web-store-installer/package.nix b/pkgs/by-name/li/linyaps-web-store-installer/package.nix
index 649e9002c5f2..9ae97b70db8a 100644
--- a/pkgs/by-name/li/linyaps-web-store-installer/package.nix
+++ b/pkgs/by-name/li/linyaps-web-store-installer/package.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace ll-installer/space.linglong.Installer.desktop \
       --replace-fail "Exec=/usr/bin/ll-installer" "Exec=$out/bin/ll-installer"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.0)' \
+        'cmake_minimum_required(VERSION 3.0...4.0)'
   '';
 
   nativeBuildInputs = [
