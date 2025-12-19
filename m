From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] tattoy: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:59 +0000
Message-ID: <472429.patch.f51883e6dfda@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/f51883e6dfda4f48aeaaabce50d91b0ee5d5ee7b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tattoy/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ta/tattoy/package.nix b/pkgs/by-name/ta/tattoy/package.nix
index 1738d66ced11..c22678cb8163 100644
--- a/pkgs/by-name/ta/tattoy/package.nix
+++ b/pkgs/by-name/ta/tattoy/package.nix
@@ -40,16 +40,22 @@ rustPlatform.buildRustPackage (attrs: {
     watch
   ];
 
-  checkFlags = [
-    # e2e tests currently fail
-    # see https://github.com/tattoy-org/tattoy/pull/104/files for discussion
-    # re-enable after PR merged
-    "--skip e2e"
-    "--skip gpu"
-  ];
-
   useNextest = true;
 
+  checkFlags =
+    lib.concatMap
+      (t: [
+        "--skip"
+        "${t}"
+      ])
+      [
+        # e2e tests currently fail
+        # see https://github.com/tattoy-org/tattoy/pull/104/files for discussion
+        # re-enable after PR merged
+        "e2e"
+        "gpu"
+      ];
+
   meta = {
     description = "Text-based compositor for modern terminals";
     homepage = "https://github.com/tattoy-org/tattoy";
