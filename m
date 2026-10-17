From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] limo: unbreak with newer libloot
Date: Sat, 17 Oct 2026 20:37:03 +0000
Message-ID: <575387.patch.ed0542993fc7@nixpkgs.nixlore.dev>
In-Reply-To: <575387@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387/commits/ed0542993fc76e0571f2484454b0aab1fbb319f8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/libloot-compat.patch | 15 +++++++++++++++
 pkgs/by-name/li/limo/package.nix          |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/li/limo/libloot-compat.patch

diff --git a/pkgs/by-name/li/limo/libloot-compat.patch b/pkgs/by-name/li/limo/libloot-compat.patch
new file mode 100644
index 000000000000..f35be7bf0915
--- /dev/null
+++ b/pkgs/by-name/li/limo/libloot-compat.patch
@@ -0,0 +1,15 @@
+diff --git a/src/core/lootdeployer.cpp b/src/core/lootdeployer.cpp
+index 81fd1e6..0af720c 100644
+--- a/src/core/lootdeployer.cpp
++++ b/src/core/lootdeployer.cpp
+@@ -186,7 +186,9 @@ void LootDeployer::sortModsByConflicts(std::optional<ProgressNode*> progress_nod
+   sfs::path prelude_path(dest_path_ / "prelude.yaml");
+   if(!sfs::exists(prelude_path))
+     prelude_path = "";
+-  loot_handle->GetDatabase().LoadLists(master_list_path, user_list_path, prelude_path);
++  loot_handle->GetDatabase().LoadMasterlistWithPrelude(master_list_path, prelude_path);
++  if(!sfs::exists(user_list_path))
++    loot_handle->GetDatabase().LoadUserlist(user_list_path);
+   if(progress_node)
+     (*progress_node)->child(1).advance();
+ 
diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index 7805921812fe..c9baacc17940 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     # remove `unrar` as fallback when libarchive fails
     ./remove-unrar.patch
 
+    # https://github.com/limo-app/limo/issues/190
+    # https://github.com/limo-app/limo/pull/191
+    ./libloot-compat.patch
+
     # fix build on gcc16
     ./fix-gcc16.patch
   ];
