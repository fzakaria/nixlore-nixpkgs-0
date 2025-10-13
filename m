From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] kanidm: 1.7.2 -> 1.7.3
Date: Mon, 13 Oct 2025 14:39:13 +0000
Message-ID: <451688.patch.5efd00c1f279@nixpkgs.nixlore.dev>
In-Reply-To: <451688@nixpkgs.nixlore.dev>
References: <451688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451688/commits/5efd00c1f27941c341d4cbb3c1bf9573637d37d6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kanidm/kanidm/releases/tag/v1.7.3
(cherry picked from commit 30575381f482bcc328c9fd57661ed6db2522289f)
---
 pkgs/by-name/ka/kanidm/1_7.nix                | 10 +++++--
 ...718a8a0325a53e0857668b8a0134d371794d.patch | 29 +++++++++++++++++++
 pkgs/by-name/ka/kanidm/generic.nix            | 26 +++++++++--------
 3 files changed, 50 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch

diff --git a/pkgs/by-name/ka/kanidm/1_7.nix b/pkgs/by-name/ka/kanidm/1_7.nix
index ac135ebcddf8..11eb5796bd70 100644
--- a/pkgs/by-name/ka/kanidm/1_7.nix
+++ b/pkgs/by-name/ka/kanidm/1_7.nix
@@ -1,5 +1,9 @@
 import ./generic.nix {
-  version = "1.7.2";
-  hash = "sha256-ETaggYPWxgEx9Vo/8Xehpi3UqkjQO/NAoOsbZxi/DeY=";
-  cargoHash = "sha256-BwrEvtujYlMWG1LNkaNvHlIbrqmEBgbr50xTz+V5KYQ=";
+  version = "1.7.3";
+  hash = "sha256-eptbxhbd3pUvYCncgKprh0qes9CjdvGUl3CsG/sHX7M=";
+  cargoHash = "sha256-M0TXGvpMkV/4U0MRYVqiWQsA+9AHdeS89noLxE2Llt0=";
+  patches = [
+    # remove 1.7.4 - https://github.com/kanidm/kanidm/issues/3813
+    ./a3bc718a8a0325a53e0857668b8a0134d371794d.patch
+  ];
 }
diff --git a/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch b/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
new file mode 100644
index 000000000000..7b07d8ec75ff
--- /dev/null
+++ b/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
@@ -0,0 +1,29 @@
+From a3bc718a8a0325a53e0857668b8a0134d371794d Mon Sep 17 00:00:00 2001
+From: Firstyear <william@blackhats.net.au>
+Date: Sat, 16 Aug 2025 13:46:23 +1000
+Subject: [PATCH] Fix account recover-disable edge case (#3796)
+
+---
+ server/lib/src/idm/server.rs | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/server/lib/src/idm/server.rs b/server/lib/src/idm/server.rs
+index 0fc6d78787..51bfbf6705 100644
+--- a/server/lib/src/idm/server.rs
++++ b/server/lib/src/idm/server.rs
+@@ -1900,6 +1900,7 @@ impl IdmServerProxyWriteTransaction<'_> {
+         let modlist = ModifyList::new_list(vec![
+             // Ensure the account is valid from *now*, and that the expiry is unset.
+             m_purge(Attribute::AccountExpire),
++            m_purge(Attribute::AccountValidFrom),
+             Modify::Present(Attribute::AccountValidFrom, v_valid_from),
+             // We need to remove other credentials too.
+             m_purge(Attribute::PassKeys),
+@@ -1934,6 +1935,7 @@ impl IdmServerProxyWriteTransaction<'_> {
+         let modlist = ModifyList::new_list(vec![
+             // Ensure that the account has no validity, and the expiry is now.
+             m_purge(Attribute::AccountValidFrom),
++            m_purge(Attribute::AccountExpire),
+             Modify::Present(Attribute::AccountExpire, v_expire),
+         ]);
+ 
diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index bbe9f9fcc064..5cf0b19d0073 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -3,6 +3,7 @@
   hash,
   cargoHash,
   unsupported ? false,
+  patches ? [ ],
 }:
 
 {
@@ -34,14 +35,8 @@
 let
   arch = if stdenv.hostPlatform.isx86_64 then "x86_64" else "generic";
 
-  versionUnderscored = builtins.replaceStrings [ "." ] [ "_" ] (
-    lib.versions.majorMinor kanidm.version
-  );
-
-  provisionPatches = [
-    (./. + "/provision-patches/${versionUnderscored}/oauth2-basic-secret-modify.patch")
-    (./. + "/provision-patches/${versionUnderscored}/recover-account.patch")
-  ];
+  versionUnderscored =
+    version: builtins.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanidm" + (lib.optionalString enableSecretProvisioning "-with-secret-provisioning");
@@ -50,15 +45,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoDepsName = "kanidm";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = finalAttrs.pname;
+    repo = finalAttrs.pname;
     rev = "refs/tags/v${version}";
     inherit hash;
   };
 
   env.KANIDM_BUILD_PROFILE = "release_nixpkgs_${arch}";
 
-  patches = lib.optionals enableSecretProvisioning provisionPatches;
+  patches =
+    patches
+    ++ lib.optionals enableSecretProvisioning [
+      (
+        ./. + "/provision-patches/${versionUnderscored finalAttrs.version}/oauth2-basic-secret-modify.patch"
+      )
+      (./. + "/provision-patches/${versionUnderscored finalAttrs.version}/recover-account.patch")
+    ];
 
   postPatch =
     let
@@ -137,7 +139,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "-vr"
         "v([0-9\\.]*)"
         "--override-filename"
-        "pkgs/by-name/ka/kanidm/${versionUnderscored}.nix"
+        "pkgs/by-name/ka/kanidm/${versionUnderscored finalAttrs.version}.nix"
       ];
     });
 
