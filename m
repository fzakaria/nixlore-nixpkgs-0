From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixosTests.nginx: make test-case instantiation reusable
Date: Mon, 19 Oct 2026 11:25:35 +0000
Message-ID: <575962.patch.a425cf4add35@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/a425cf4add35dc3c2759e7bb1aa4f4f48c981728
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx/default.nix | 66 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index 38e761dd2364..23667eab1ac5 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -6,34 +6,42 @@ let
     mainline = builtins.getAttr "nginxMainline";
     stable = builtins.getAttr "nginxStable";
   };
-in
-recurseIntoAttrs (
-  mapAttrs (
-    name: mkPackage:
+
+  callTest =
+    mkPackage: name: path:
+    runTest (import path { inherit mkPackage name lib; });
+
+  tests = {
+    auth = ./auth.nix;
+    basic = ./basic.nix;
+    compression = ./compression.nix;
+    etag = ./etag.nix;
+    etag-compression = ./etag-compression.nix;
+    globalredirect = ./globalredirect.nix;
+    dynamic-modules = ./dynamic-modules.nix;
+    grpc-error-pages = ./grpc-error-pages.nix;
+    lua = ./lua.nix;
+    mime = ./mime.nix;
+    modsecurity = ./modsecurity.nix;
+    moreheaders = ./moreheaders.nix;
+    njs = ./njs.nix;
+    otel = ./otel.nix;
+    proxyprotocol = ./proxyprotocol;
+    pubhtml = ./pubhtml.nix;
+    sso = ./sso.nix;
+    status-page = ./status-page.nix;
+    tmpdir = ./tmpdir.nix;
+    unix-socket = ./unix-socket.nix;
+  };
+
+  mkTestCases =
+    tests: name: mkPackage:
     let
-      callTest = path: runTest (import path { inherit mkPackage name lib; });
+      callTest' = callTest mkPackage name;
     in
-    mapAttrs (const callTest) {
-      auth = ./auth.nix;
-      basic = ./basic.nix;
-      compression = ./compression.nix;
-      etag = ./etag.nix;
-      etag-compression = ./etag-compression.nix;
-      globalredirect = ./globalredirect.nix;
-      dynamic-modules = ./dynamic-modules.nix;
-      grpc-error-pages = ./grpc-error-pages.nix;
-      lua = ./lua.nix;
-      mime = ./mime.nix;
-      modsecurity = ./modsecurity.nix;
-      moreheaders = ./moreheaders.nix;
-      njs = ./njs.nix;
-      otel = ./otel.nix;
-      proxyprotocol = ./proxyprotocol;
-      pubhtml = ./pubhtml.nix;
-      sso = ./sso.nix;
-      status-page = ./status-page.nix;
-      tmpdir = ./tmpdir.nix;
-      unix-socket = ./unix-socket.nix;
-    }
-  ) packages
-)
+    mapAttrs (const callTest') tests;
+in
+recurseIntoAttrs (mapAttrs (mkTestCases tests) packages)
+// {
+  inherit callTest tests;
+}
