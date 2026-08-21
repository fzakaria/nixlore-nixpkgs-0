From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] opencloud{,-production}: nix-update-script after generic packages
Date: Fri, 21 Aug 2026 10:22:31 +0000
Message-ID: <555011.patch.3ba849776eb0@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/3ba849776eb0f2aeb2d0b8f282e8682b28ce2b9b
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with version regex:
- opencloud-production: update until patch release of defined major.minor
- opencloud: update until latest release of defined major
---
 pkgs/by-name/op/opencloud/generic.nix    | 7 ++++++-
 pkgs/by-name/op/opencloud/package.nix    | 4 ++++
 pkgs/by-name/op/opencloud/production.nix | 4 ++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
index e97087a1d979..4099ac3f1e65 100644
--- a/pkgs/by-name/op/opencloud/generic.nix
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -226,7 +226,12 @@ buildGoModule (finalAttrs: {
   passthru = {
     inherit web idp-web;
     tests = { inherit (nixosTests) opencloud; }; # TODO: parametrize
-    updateScript = nix-update-script { }; # TODO: nixUpdateExtraArgs
+    updateScript = nix-update-script {
+      extraArgs = nixUpdateExtraArgs ++ [
+        "--version-regex"
+        "v(${if production then lib.versions.majorMinor else lib.versions.major version}\\.[0-9.]+)"
+      ];
+    };
   };
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index c3668d1fdcae..340cf30ff6db 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -6,4 +6,8 @@ import ./generic.nix {
   webHash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
   webPnpmDepsHash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
   idpWebPnpmDepsHash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
+  nixUpdateExtraArgs = [
+    "--override-filename"
+    "pkgs/by-name/op/opencloud/package.nix"
+  ];
 }
diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
index 123376bb590f..82cfab6702a5 100644
--- a/pkgs/by-name/op/opencloud/production.nix
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -6,4 +6,8 @@ import ./generic.nix {
   webHash = "sha256-Wg4VGweWBiTRGDRIbe4spFQB1MEC25zXZBAIa4+YttY=";
   webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
   idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
+  nixUpdateExtraArgs = [
+    "--override-filename"
+    "pkgs/by-name/op/opencloud/production.nix"
+  ];
 }
