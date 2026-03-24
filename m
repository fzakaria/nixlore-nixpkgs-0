From: "control-o" <ctrl.o.ctrl.i@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-hoot: add missing dependencies for hoot repl Hoot 0.8.0 added a binary and two new modules `(hoot repl)` and `(hoot web-server)` that need `guile-fibers` and `guile-websocket` to be present during compilation. The hoot binary also needs to be wrapped and runs on nodejs so it was added as a dependency
Date: Tue, 24 Mar 2026 00:09:37 +0000
Message-ID: <502871.patch.0e44b69db033@nixpkgs.nixlore.dev>
In-Reply-To: <502871@nixpkgs.nixlore.dev>
References: <502871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502871/commits/0e44b69db033d6b2feada010035118c80b16e263
X-GitHub-Login: control-o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jinser Kafka <aimer@purejs.icu>
---
 pkgs/by-name/gu/guile-hoot/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index a3bca3085e05..6849a75af93a 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -3,7 +3,12 @@
   stdenv,
   fetchFromCodeberg,
   autoreconfHook,
+  makeWrapper,
+  nodejs,
   guile,
+  guile-websocket,
+  guile-fibers,
+  guile-gnutls,
   pkg-config,
   texinfo,
   nix-update-script,
@@ -21,11 +26,30 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    makeWrapper
     autoreconfHook
     guile
     pkg-config
     texinfo
+    nodejs
   ];
+  propagatedBuildInputs = [
+    guile-fibers
+    guile-websocket
+    guile-gnutls
+  ];
+
+  postInstall =
+    let
+      libs = [ "$out" ] ++ finalAttrs.propagatedBuildInputs;
+    in
+    ''
+      cp ./repl/repl.js $out/share/guile-hoot/0.8.0/repl/repl.js
+      wrapProgram $out/bin/hoot \
+        --prefix GUILE_LOAD_PATH : ${lib.makeSearchPath guile.siteDir libs} \
+        --prefix GUILE_LOAD_COMPILED_PATH : ${lib.makeSearchPath guile.siteCcacheDir libs}
+    '';
+
   buildInputs = [
     guile
   ];
@@ -41,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jinser ];
     platforms = lib.platforms.unix;
+    mainProgram = "hoot";
   };
 })
