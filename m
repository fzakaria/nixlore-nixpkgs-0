From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rust/import-cargo-lock: only perform prefix checks once
Date: Wed, 15 Jul 2026 01:49:07 +0000
Message-ID: <542030.patch.36250059ace1@nixpkgs.nixlore.dev>
In-Reply-To: <542030@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030/commits/36250059ace1b53ec87940bc17770dd057e6f10a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 3fd728fbbe9d..3672666cbfab 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -27,6 +27,11 @@ let
     removePrefix
     ;
 
+  hasGitPrefix = hasPrefix "git+";
+  hasSparsePrefix = hasPrefix "sparse+";
+  hasRegistryPrefix = hasPrefix "registry+";
+  removeRegistryPrefix = removePrefix "registry+";
+
   # Parse a git source into different components.
   parseGit =
     src:
@@ -119,7 +124,7 @@ let
   depCrates = deepSeq gitShaOutputHash (map mkCrate depPackages);
 
   # Map package name + version to git commit SHA for packages with a git source.
-  namesGitShas = listToAttrs (map nameGitSha (filter (pkg: hasPrefix "git+" pkg.source) depPackages));
+  namesGitShas = listToAttrs (map nameGitSha (filter (pkg: hasGitPrefix pkg.source) depPackages));
 
   # Convert the attrset provided through the `outputHashes` argument to a
   # a mapping from git commit SHA -> output hash.
@@ -173,11 +178,10 @@ let
     pkg:
     let
       gitParts = parseGit pkg.source;
-      registryIndexUrl = removePrefix "registry+" pkg.source;
+      registryIndexUrl = removeRegistryPrefix pkg.source;
     in
     if
-      (hasPrefix "registry+" pkg.source || hasPrefix "sparse+" pkg.source)
-      && hasAttr registryIndexUrl registries
+      (hasRegistryPrefix pkg.source || hasSparsePrefix pkg.source) && hasAttr registryIndexUrl registries
     then
       let
         crateTarball = fetchCrate pkg registries.${registryIndexUrl};
