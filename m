From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redshift-plasma-applet: fix build with cmake4
Date: Fri, 24 Oct 2025 00:28:39 +0000
Message-ID: <455078.patch.165e024bfeb1@nixpkgs.nixlore.dev>
In-Reply-To: <455078@nixpkgs.nixlore.dev>
References: <455078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455078/commits/165e024bfeb1b35f1b5f0d967b301880c1c6adae
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift-plasma-applet/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
index 8a198a702eaa..8568d2acd312 100644
--- a/pkgs/applications/misc/redshift-plasma-applet/default.nix
+++ b/pkgs/applications/misc/redshift-plasma-applet/default.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation {
     substituteInPlace package/contents/ui/config/ConfigAdvanced.qml \
       --replace "'redshift -V'" \
                 "'${redshift}/bin/redshift -V'"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   nativeBuildInputs = [
