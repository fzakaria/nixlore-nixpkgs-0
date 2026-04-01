From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] shelfmark: add `withInternalBypasser` feature flag
Date: Wed, 01 Apr 2026 21:20:13 +0000
Message-ID: <505822.patch.fce9e918cd7a@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/fce9e918cd7a0a8720508bf826ac04eb9102e5c3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows using the internal Bypasser that requires seleniumbase
---
 pkgs/by-name/sh/shelfmark/package.nix | 72 ++++++++++++++++-----------
 1 file changed, 42 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index ca13ad35ae59..ba31f52e4623 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -7,34 +7,43 @@
   nixosTests,
   shelfmark-frontend,
   unrar-free,
+  chromedriver,
+
+  withInternalBypasser ? false,
 }:
 
 let
-  pythonDeps = with python3Packages; [
-    flask
-    flask-cors
-    flask-socketio
-    python-socketio
-    requests
-    pysocks
-    defusedxml
-    beautifulsoup4
-    tqdm
-    dnspython
-    gunicorn
-    gevent
-    gevent-websocket
-    psutil
-    emoji
-    rarfile
-    qbittorrent-api
-    transmission-rpc
-    authlib
-    apprise
-  ];
+  pythonDeps =
+    with python3Packages;
+    [
+      flask
+      flask-cors
+      flask-socketio
+      python-socketio
+      requests
+      pysocks
+      defusedxml
+      beautifulsoup4
+      tqdm
+      dnspython
+      gunicorn
+      gevent
+      gevent-websocket
+      psutil
+      emoji
+      rarfile
+      qbittorrent-api
+      transmission-rpc
+      authlib
+      apprise
+    ]
+    ++ lib.optionals withInternalBypasser [ python3Packages.seleniumbase ];
+
+  descriptionSuffix = if withInternalBypasser then ", including internal bypasser" else "";
+  pnameSuffix = if withInternalBypasser then "-full" else "";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "shelfmark";
+  pname = "shelfmark${pnameSuffix}";
   version = "1.2.1";
 
   src = fetchFromGitHub {
@@ -64,14 +73,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${python3Packages.python.interpreter} $out/bin/shelfmark \
       --prefix PATH : ${
-        lib.makeBinPath [
-          python3Packages.python
-          unrar-free
-        ]
+        lib.makeBinPath (
+          [
+            python3Packages.python
+            unrar-free
+          ]
+          ++ lib.optionals withInternalBypasser [ chromedriver ]
+        )
       } \
       --set PYTHONPATH "$out/libexec:$program_PYTHONPATH" \
-      --set USING_EXTERNAL_BYPASSER true \
-      --add-flags "-m gunicorn.app.wsgiapp --worker-class geventwebsocket.gunicorn.workers.GeventWebSocketWorker --workers 1 -t 300 shelfmark.main:app"
+      --add-flags "-m gunicorn.app.wsgiapp --worker-class geventwebsocket.gunicorn.workers.GeventWebSocketWorker --workers 1 -t 300 shelfmark.main:app" \
+      ${if !withInternalBypasser then "--set USING_EXTERNAL_BYPASSER true" else ""}
 
     runHook postInstall
   '';
@@ -86,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Self-hosted web interface for searching and downloading books and audiobooks";
+    description = "Self-hosted web interface for searching and downloading books and audiobooks${descriptionSuffix}";
     homepage = "https://github.com/calibrain/shelfmark";
     changelog = "https://github.com/calibrain/shelfmark/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
