From: "Daniel Patrick Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-jemalloc-sys: add opt-in static linkage
Date: Thu, 19 Nov 2026 15:14:27 +0000
Message-ID: <590492.patch.423aa5b6c2f7@nixpkgs.nixlore.dev>
In-Reply-To: <590492@nixpkgs.nixlore.dev>
References: <590492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590492/commits/423aa5b6c2f70b77f5342d14a8a6001cc451e736
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode(2.3.2)/ses_e0c9ba668ffeTjSpF5849CxuCa:openai/gpt-6.2-sol-fast
---
 pkgs/by-name/ru/rust-jemalloc-sys/package.nix | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
index c29332b4b91b..8a1dfc984772 100644
--- a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
+++ b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
@@ -5,6 +5,7 @@
   writeText,
 
   unprefixed ? false,
+  static ? false,
 }:
 
 let
@@ -16,18 +17,29 @@ let
     && !stdenv.hostPlatform.isDarwin
     && !stdenv.hostPlatform.isAndroid;
 
+  mkJemallocHook =
+    library:
+    writeText "setup-hook.sh" ''
+      export JEMALLOC_OVERRIDE="@out@/lib/${library}"
+    '';
+
 in
-jemalloc.overrideAttrs (oldAttrs: {
-  configureFlags =
-    oldAttrs.configureFlags
-    ++ [
-      "--with-private-namespace=_rjem_"
-    ]
-    ++ lib.optionals (!unprefixed') [
-      "--with-jemalloc-prefix=_rjem_"
-    ];
+jemalloc.overrideAttrs (
+  oldAttrs:
+  {
+    configureFlags =
+      oldAttrs.configureFlags
+      ++ [
+        "--with-private-namespace=_rjem_"
+      ]
+      ++ lib.optionals (!unprefixed') [
+        "--with-jemalloc-prefix=_rjem_"
+      ];
 
-  setupHook = writeText "setup-hook.sh" ''
-    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
-  '';
-})
+    setupHook = mkJemallocHook "libjemalloc${stdenv.hostPlatform.extensions.library}";
+  }
+  // lib.optionalAttrs static {
+    dontDisableStatic = true;
+    setupHook = mkJemallocHook "libjemalloc_pic.a";
+  }
+)
