From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lupa: gate devendoring on meta.available
Date: Wed, 06 May 2026 18:53:44 +0000
Message-ID: <517405.patch.4208ef5bf1f0@nixpkgs.nixlore.dev>
In-Reply-To: <517405@nixpkgs.nixlore.dev>
References: <517405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517405/commits/4208ef5bf1f076a7b0dcc472700ee15c60f18522
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes eval on aarch64-linux
zhf https://github.com/NixOS/nixpkgs/issues/516381
---
 .../python-modules/lupa/default.nix           | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
index 64d1ff7f8671..3c82fbc43603 100644
--- a/pkgs/development/python-modules/lupa/default.nix
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -42,13 +42,27 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     (
       set -x
-      rm -rf third-party/lua51;    cp -r ${srcOnly lua5_1}     third-party/lua51
-      rm -rf third-party/lua52;    cp -r ${srcOnly lua5_2}/src third-party/lua52
-      rm -rf third-party/lua53;    cp -r ${srcOnly lua5_3}/src third-party/lua53
-      rm -rf third-party/lua54;    cp -r ${srcOnly lua5_4}/src third-party/lua54
-      rm -rf third-party/lua55;    cp -r ${srcOnly lua5_5}/src third-party/lua55
-      rm -rf third-party/luajit20; cp -r ${srcOnly luajit_2_0} third-party/luajit20
-      rm -rf third-party/luajit21; cp -r ${srcOnly luajit_2_1} third-party/luajit21
+      ${lib.optionalString lua5_1.meta.available ''
+        rm -rf third-party/lua51;    cp -r ${srcOnly lua5_1}     third-party/lua51
+      ''}
+      ${lib.optionalString lua5_2.meta.available ''
+        rm -rf third-party/lua52;    cp -r ${srcOnly lua5_2}/src third-party/lua52
+      ''}
+      ${lib.optionalString lua5_3.meta.available ''
+        rm -rf third-party/lua53;    cp -r ${srcOnly lua5_3}/src third-party/lua53
+      ''}
+      ${lib.optionalString lua5_4.meta.available ''
+        rm -rf third-party/lua54;    cp -r ${srcOnly lua5_4}/src third-party/lua54
+      ''}
+      ${lib.optionalString lua5_5.meta.available ''
+        rm -rf third-party/lua55;    cp -r ${srcOnly lua5_5}/src third-party/lua55
+      ''}
+      ${lib.optionalString luajit_2_0.meta.available ''
+        rm -rf third-party/luajit20; cp -r ${srcOnly luajit_2_0} third-party/luajit20
+      ''}
+      ${lib.optionalString luajit_2_1.meta.available ''
+        rm -rf third-party/luajit21; cp -r ${srcOnly luajit_2_1} third-party/luajit21
+      ''}
       chmod -R +w third-party/*
     )
   '';
