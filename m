From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] opencloud: refactor maintainers, add deadbaed
Date: Fri, 21 Aug 2026 10:22:33 +0000
Message-ID: <555011.patch.25e71db801c5@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/25e71db801c5fcbb80b6b9c4715db2a732dbf2bf
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/generic.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
index 4fb43e8a77cc..b69442b723e5 100644
--- a/pkgs/by-name/op/opencloud/generic.nix
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -32,6 +32,11 @@
 }:
 
 let
+  maintainers = with lib.maintainers; [
+    christoph-heiss
+    k900
+    deadbaed
+  ];
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "opencloud";
@@ -91,11 +96,8 @@ let
       homepage = "https://github.com/opencloud-eu/web";
       changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
       license = lib.licenses.agpl3Only;
-      maintainers = with lib.maintainers; [
-        christoph-heiss
-        k900
-      ];
       platforms = lib.platforms.all;
+      inherit maintainers;
     };
   });
 
@@ -141,11 +143,8 @@ let
       homepage = "https://github.com/opencloud-eu/opencloud";
       changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
       license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [
-        christoph-heiss
-        k900
-      ];
       platforms = lib.platforms.all;
+      inherit maintainers;
     };
   });
 in
@@ -243,10 +242,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/opencloud-eu/opencloud";
     changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-      k900
-    ];
     mainProgram = "opencloud";
+    inherit maintainers;
   };
 })
