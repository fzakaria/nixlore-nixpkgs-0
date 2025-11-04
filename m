From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: unbreak
Date: Tue, 04 Nov 2025 23:07:17 +0000
Message-ID: <458647.patch.e55f84427e73@nixpkgs.nixlore.dev>
In-Reply-To: <458647@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647/commits/e55f84427e7377300cf2dd88da5667c5b9a79b39
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by running `nix fmt` locally.
---
 ci/default.nix                 |  9 ++++++++-
 ci/treefmt-nix-biome-fix.patch | 15 +++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 ci/treefmt-nix-biome-fix.patch

diff --git a/ci/default.nix b/ci/default.nix
index 972c679a1492..84de2bc6d0b5 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -30,7 +30,14 @@ let
         inherit (pinned.treefmt-nix) url;
         sha256 = pinned.treefmt-nix.hash;
       };
-      treefmtEval = (import treefmtNixSrc).evalModule pkgs {
+      # Will be upstreamed shortly
+      # error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
+      patchedTreefmtNixSrc = pkgs.applyPatches {
+        src = treefmtNixSrc;
+        name = "unbreak-ci-20251104";
+        patches = [ ./treefmt-nix-biome-fix.patch ];
+      };
+      treefmtEval = (import patchedTreefmtNixSrc).evalModule pkgs {
         # Important: The auto-rebase script uses `git filter-branch --tree-filter`,
         # which creates trees within the Git repository under `.git-rewrite/t`,
         # notably without having a `.git` themselves.
diff --git a/ci/treefmt-nix-biome-fix.patch b/ci/treefmt-nix-biome-fix.patch
new file mode 100644
index 000000000000..53ace46f4411
--- /dev/null
+++ b/ci/treefmt-nix-biome-fix.patch
@@ -0,0 +1,15 @@
+diff --git a/programs/biome.nix b/programs/biome.nix
+index 287aabd..e261ef9 100644
+--- a/programs/biome.nix
++++ b/programs/biome.nix
+@@ -14,8 +14,8 @@ let
+   biomeVersion = if builtins.match "^1\\." pkgs.biome.version != null then "1.9.4" else "2.1.2";
+   schemaUrl = "https://biomejs.dev/schemas/${biomeVersion}/schema.json";
+   schemaSha256s = {
+-    "1.9.4" = "sha256:0yzw4vymwpa7akyq45v7kkb9gp0szs6zfm525zx2vh1d80568dlz";
+-    "2.1.2" = "sha256:07qlk53lja9rsa46b8nv3hqgdzc9mif5r1nwh7i8mrxcqmfp99s2";
++    "1.9.4" = "sha256:0xia00hbazxnddinwx5bcfy3mrm8q31qgx78jcrj9q34nhn18jaa";
++    "2.1.2" = "sha256:1d909q6abxc3kcaqx4b9ibkfgzpwds5l8cylans8gpz0kvl3b1lz";
+   };
+   schemaSha256 = schemaSha256s.${biomeVersion};
+ 
