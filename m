From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] kanidm_1_7: 1.7.3 -> 1.7.4
Date: Mon, 13 Oct 2025 14:39:14 +0000
Message-ID: <451688.patch.d7116ee25e9b@nixpkgs.nixlore.dev>
In-Reply-To: <451688@nixpkgs.nixlore.dev>
References: <451688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451688/commits/d7116ee25e9bc255c353129f1651e03b45ccccff
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.7.4
(cherry picked from commit 43ae6d8b4686b31867234e1692a1a5f2134080fc)
---
 pkgs/by-name/ka/kanidm/1_7.nix                | 11 +++----
 ...718a8a0325a53e0857668b8a0134d371794d.patch | 29 -------------------
 2 files changed, 4 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch

diff --git a/pkgs/by-name/ka/kanidm/1_7.nix b/pkgs/by-name/ka/kanidm/1_7.nix
index 11eb5796bd70..aa1355aeb93f 100644
--- a/pkgs/by-name/ka/kanidm/1_7.nix
+++ b/pkgs/by-name/ka/kanidm/1_7.nix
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
diff --git a/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch b/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
deleted file mode 100644
index 7b07d8ec75ff..000000000000
--- a/pkgs/by-name/ka/kanidm/a3bc718a8a0325a53e0857668b8a0134d371794d.patch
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
