From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.tdlib: fix build
Date: Mon, 23 Mar 2026 23:49:29 +0000
Message-ID: <502863.patch.3b2afbe094bf@nixpkgs.nixlore.dev>
In-Reply-To: <502863@nixpkgs.nixlore.dev>
References: <502863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502863/commits/3b2afbe094bf3cb254a211288ebbb23e68acacb1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/tdlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/emilua-plugins/tdlib/default.nix b/pkgs/development/emilua-plugins/tdlib/default.nix
index 8820e9c88f99..927071f514ee 100644
--- a/pkgs/development/emilua-plugins/tdlib/default.nix
+++ b/pkgs/development/emilua-plugins/tdlib/default.nix
@@ -67,7 +67,12 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.4 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)" \
       --replace-warn 'pkg_get_variable(EMILUA_PLUGINSDIR emilua pluginsdir)' 'set(EMILUA_PLUGINSDIR "${"$"}{CMAKE_INSTALL_PREFIX}/${emilua.sitePackages}")'
+    substituteInPlace td/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.2 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace td/td/generate/tl-parser/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   passthru = {
