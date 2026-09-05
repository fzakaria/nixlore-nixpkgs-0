From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: warn on deprecated `apsl10` and `apsl20` identifiers
Date: Sat, 05 Sep 2026 00:50:16 +0000
Message-ID: <560067.patch.31e9529c6f18@nixpkgs.nixlore.dev>
In-Reply-To: <560067@nixpkgs.nixlore.dev>
References: <560067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560067/commits/31e9529c6f1884441be9b3b6f9142b52aa3a23e8
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 32 +++++++++++++++++++-------------
 lib/meta.nix              |  2 +-
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 6ddb588312fa..9207610fa671 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -18,8 +18,8 @@ let
       inherit
         shortName
         free
-        deprecated
         redistributable
+        deprecated
         ;
       licenseType = "simple";
     }
@@ -1764,18 +1764,24 @@ lib.mapAttrs mkLicense (
   }
   // {
     # TODO: remove legacy aliases
-    apsl10 = {
-      # deprecated for consistency with `apple-psl20`; use `apple-psl10`
-      spdxId = "APSL-1.0";
-      fullName = "Apple Public Source License 1.0";
-      deprecated = true;
-    };
-    apsl20 = {
-      # deprecated due to confusion with Apache-2.0; use `apple-psl20`
-      spdxId = "APSL-2.0";
-      fullName = "Apple Public Source License 2.0";
-      deprecated = true;
-    };
+    apsl10 =
+      lib.warn # For removal in release 27.05
+        "The `apsl10` license identifier is deprecated. It should be replaced with the `apple-psl10` identifier."
+        {
+          # deprecated for consistency with `apple-psl20`; use `apple-psl10`
+          spdxId = "APSL-1.0";
+          fullName = "Apple Public Source License 1.0";
+          deprecated = true;
+        };
+    apsl20 =
+      lib.warn # For removal in release 27.05
+        "The `apsl20` license identifier is deprecated because of persistent confusion with the `asl20` license. Verify that this wasn't intended to be the Apache 2.0 license, then replace it with the `apple-psl20` identifier."
+        {
+          # deprecated due to confusion with Apache-2.0; use `apple-psl20`
+          spdxId = "APSL-2.0";
+          fullName = "Apple Public Source License 2.0";
+          deprecated = true;
+        };
     gpl2 = {
       spdxId = "GPL-2.0";
       fullName = "GNU General Public License v2.0";
diff --git a/lib/meta.nix b/lib/meta.nix
index 1defd305abc0..de50e9777e8b 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -390,7 +390,7 @@ rec {
   licensesSpdx = mapAttrs' (_key: license: {
     name = license.spdxId;
     value = license;
-  }) (filterAttrs (_key: license: license ? spdxId) lib.licenses);
+  }) (filterAttrs (_key: license: license ? spdxId) (removeAttrs lib.licenses [ "apsl10" "apsl20" ]));
 
   /**
     Get the corresponding attribute in lib.licenses from the SPDX ID
