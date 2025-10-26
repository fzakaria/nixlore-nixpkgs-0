From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fetchzip: restructure with lib.extendMkDerivation (not formatted)
Date: Sun, 26 Oct 2025 20:09:51 +0000
Message-ID: <455994.patch.d4299caae9f5@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994/commits/d4299caae9f5909e6dd338dc736f4d52a7a97589
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 246ab3ea155b..a5da6f22fb65 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -14,6 +14,19 @@
   glibcLocalesUtf8,
 }:
 
+lib.extendMkDerivation {
+  constructDrv = fetchurl;
+
+  excludeDrvArgNames = [
+    "extraPostFetch"
+
+    # TODO(@ShamrockLee): Move these arguments to derivationArgs when available.
+    "extension"
+    "stripRoot"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
 {
   url ? "",
   urls ? [ ],
@@ -41,7 +54,6 @@ let
       baseNameOf (if url != "" then url else builtins.head urls);
 in
 
-fetchurl (
   {
     inherit name;
     recursiveHash = true;
@@ -97,12 +109,5 @@ fetchurl (
     '';
     # ^ Remove non-owner write permissions
     # Fixes https://github.com/NixOS/nixpkgs/issues/38649
-  }
-  // removeAttrs args [
-    "stripRoot"
-    "extraPostFetch"
-    "postFetch"
-    "extension"
-    "nativeBuildInputs"
-  ]
-)
+  };
+}
