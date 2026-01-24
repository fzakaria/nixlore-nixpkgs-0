From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity: skip fixup on darwin
Date: Sat, 24 Jan 2026 08:56:32 +0000
Message-ID: <483302.patch.37125e6e3e08@nixpkgs.nixlore.dev>
In-Reply-To: <483302@nixpkgs.nixlore.dev>
References: <483302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483302/commits/37125e6e3e089c6babb028eb1a6ba19a49ee1f86
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 28 +++++++++++++++----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index ca56db0b01cb..8565f6a56e8e 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -34,6 +34,11 @@ in
 
   sourceRoot = if hostPlatform.isDarwin then "Antigravity.app" else "Antigravity";
 
+  # Editing files within the app bundle causes the bundle's signature to be invalidated,
+  # which prevents launching starting with macOS Ventura for notarized apps.
+  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
   # When running inside an FHS environment, try linking Google Chrome or Chromium
   # to the hardcoded Playwright search path: /opt/google/chrome/chrome
   buildFHSEnv =
@@ -80,14 +85,15 @@ in
     ];
   };
 }).overrideAttrs
-  (oldAttrs: {
-    # Disable update checks
-    nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ jq ];
-    postPatch = (oldAttrs.postPatch or "") + ''
-      productJson="${
-        if stdenv.hostPlatform.isDarwin then "Contents/Resources" else "resources"
-      }/app/product.json"
-      data=$(jq 'del(.updateUrl)' "$productJson")
-      echo "$data" > "$productJson"
-    '';
-  })
+  (
+    oldAttrs:
+    lib.optionalAttrs (!hostPlatform.isDarwin) {
+      # Disable update checks
+      nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ jq ];
+      postPatch = (oldAttrs.postPatch or "") + ''
+        productJson="resources/app/product.json"
+        data=$(jq 'del(.updateUrl)' "$productJson")
+        echo "$data" > "$productJson"
+      '';
+    }
+  )
