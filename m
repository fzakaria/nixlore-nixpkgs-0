From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] magnum-integration: add yoga support
Date: Wed, 04 Nov 2026 13:27:02 +0000
Message-ID: <583190.patch.d6caa09a009e@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/d6caa09a009e85e573f985ce5be1c435c9c6344b
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnum-integration/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index cd293d1ff4e7..d0c158ecce35 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -5,13 +5,14 @@
   cmake,
   magnum,
   magnum-plugins,
+  magnum-extras,
   corrade,
   bullet,
   dartsim,
   eigen,
   glm,
   imgui,
-  yoga ? null,
+  yoga,
   # builds and tests
   withImguiIntegration ? true,
   withBulletIntegration ? false,
@@ -19,15 +20,18 @@
   withEigenIntegration ? true,
   withGlmIntegration ? false,
   # FIXME
-  withYogaIntegration ? false, # needs yoga, not packaged yet
+  withYogaIntegration ? true,
 }:
 
 let
-  magnumWithPlugins = magnum.withPlugins [
-    (magnum-plugins.override {
-      withAssimpImporter = withDartIntegration; # needed for tests
-    })
-  ];
+  magnumWithPlugins = magnum.withPlugins (
+    [
+      (magnum-plugins.override {
+        withAssimpImporter = withDartIntegration; # needed for tests
+      })
+    ]
+    ++ lib.optional withYogaIntegration magnum-extras
+  );
 
 in
 
