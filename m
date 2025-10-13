From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_7: 1.7.3 -> 1.7.4
Date: Mon, 13 Oct 2025 14:10:40 +0000
Message-ID: <451679.patch.43ae6d8b4686@nixpkgs.nixlore.dev>
In-Reply-To: <451679@nixpkgs.nixlore.dev>
References: <451679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451679/commits/43ae6d8b4686b31867234e1692a1a5f2134080fc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.7.4
---
 pkgs/servers/kanidm/1_7.nix                   | 11 +++----
 ...718a8a0325a53e0857668b8a0134d371794d.patch | 29 -------------------
 pkgs/servers/kanidm/generic.nix               |  2 +-
 3 files changed, 5 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/servers/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch

diff --git a/pkgs/servers/kanidm/1_7.nix b/pkgs/servers/kanidm/1_7.nix
index 11eb5796bd70..aa1355aeb93f 100644
--- a/pkgs/servers/kanidm/1_7.nix
+++ b/pkgs/servers/kanidm/1_7.nix
@@ -1,9 +1,6 @@
 import ./generic.nix {
-  version = "1.7.3";
-  hash = "sha256-eptbxhbd3pUvYCncgKprh0qes9CjdvGUl3CsG/sHX7M=";
-  cargoHash = "sha256-M0TXGvpMkV/4U0MRYVqiWQsA+9AHdeS89noLxE2Llt0=";
-  patches = [
-    # remove 1.7.4 - https://github.com/kanidm/kanidm/issues/3813
-    ./a3bc718a8a0325a53e0857668b8a0134d371794d.patch
-  ];
+  version = "1.7.4";
+  hash = "sha256-nWwwcRmCfKJECYN/5w30W3sDu9BqIGonF4ke8F04x3E=";
+  cargoHash = "sha256-h5jeQxvYzHRVfNYYh9qKukE4h4nhDyuRou2xuZq4AdM=";
+  patches = [ ];
 }
diff --git a/pkgs/servers/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch b/pkgs/servers/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
deleted file mode 100644
index 7b07d8ec75ff..000000000000
--- a/pkgs/servers/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From a3bc718a8a0325a53e0857668b8a0134d371794d Mon Sep 17 00:00:00 2001
-From: Firstyear <william@blackhats.net.au>
-Date: Sat, 16 Aug 2025 13:46:23 +1000
-Subject: [PATCH] Fix account recover-disable edge case (#3796)
-
----
- server/lib/src/idm/server.rs | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/server/lib/src/idm/server.rs b/server/lib/src/idm/server.rs
-index 0fc6d78787..51bfbf6705 100644
---- a/server/lib/src/idm/server.rs
-+++ b/server/lib/src/idm/server.rs
-@@ -1900,6 +1900,7 @@ impl IdmServerProxyWriteTransaction<'_> {
-         let modlist = ModifyList::new_list(vec![
-             // Ensure the account is valid from *now*, and that the expiry is unset.
-             m_purge(Attribute::AccountExpire),
-+            m_purge(Attribute::AccountValidFrom),
-             Modify::Present(Attribute::AccountValidFrom, v_valid_from),
-             // We need to remove other credentials too.
-             m_purge(Attribute::PassKeys),
-@@ -1934,6 +1935,7 @@ impl IdmServerProxyWriteTransaction<'_> {
-         let modlist = ModifyList::new_list(vec![
-             // Ensure that the account has no validity, and the expiry is now.
-             m_purge(Attribute::AccountValidFrom),
-+            m_purge(Attribute::AccountExpire),
-             Modify::Present(Attribute::AccountExpire, v_expire),
-         ]);
- 
diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 324a5f596517..427388cb5652 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -149,7 +149,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "-vr"
         "v(${lib.versions.major finalAttrs.version}\\.${lib.versions.minor finalAttrs.version}\\.[0-9]*)"
         "--override-filename"
-        "pkgs/by-name/ka/kanidm/${versionUnderscored finalAttrs}.nix"
+        "pkgs/servers/kanidm/${versionUnderscored finalAttrs}.nix"
       ];
     });
 
