From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] libgit2: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:46 +0000
Message-ID: <447520.patch.9cdc10946432@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/9cdc10946432c9e4d4f3cfe670a651430914f1a7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgit2/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 20655c7b77e1..20b070359a7a 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -82,6 +82,18 @@ stdenv.mkDerivation (finalAttrs: {
     # failed to set permissions on ...: Operation not permitted
     testArgs+=(-xrepo::init::extended_1)
     testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
+  ''
+  + lib.optionalString stdenv.buildPlatform.isCygwin ''
+    testArgs+=(
+      -xiterator::workdir::skips_unreadable_dirs
+      -xodb::loose::permissions_standard
+      -xodb::loose::permissions_readonly
+      -xodb::loose::permissions_readwrite
+      -xpack::packbuilder::permissions_readwrite
+      -xstatus::worktree::unreadable
+    )
+  ''
+  + ''
 
     (
       set -x
