From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.git.lix: 2.96.0-pre-20260408_bc9fb560ac2d -> 2.97.0-pre-20261014_3c5f629014e9
Date: Fri, 16 Oct 2026 22:57:16 +0000
Message-ID: <575023.patch.70d48c531be8@nixpkgs.nixlore.dev>
In-Reply-To: <575023@nixpkgs.nixlore.dev>
References: <575023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575023/commits/70d48c531be8f9e02d55cc3d12c93e68caf1c31c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix |  6 +++++-
 pkgs/tools/package-management/lix/git.nix     | 11 +++++++----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 39c86f7687e2..e754aa855c0d 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -201,7 +201,11 @@ lib.makeExtensible (
     git = self.makeLixScope {
       attrName = "git";
 
-      lix-args = import ./git.nix { inherit fetchFromGitea rustPlatform; };
+      lix-args = (import ./git.nix { inherit fetchFromGitea rustPlatform; }) // {
+        patches = [
+          ./lix-rs-tests-whole-archive.patch
+        ];
+      };
     };
 
     latest = self.lix_2_95;
diff --git a/pkgs/tools/package-management/lix/git.nix b/pkgs/tools/package-management/lix/git.nix
index 47e4b3cbae9b..4d510cc9f0ef 100644
--- a/pkgs/tools/package-management/lix/git.nix
+++ b/pkgs/tools/package-management/lix/git.nix
@@ -3,20 +3,23 @@
   rustPlatform,
 }:
 rec {
-  version = "2.96.0-pre-20260408_${builtins.substring 0 12 src.rev}";
+  version = "2.97.0-pre-20261014_${builtins.substring 0 12 src.rev}";
+
+  useMimalloc = true;
+  useLicxxbridge = true;
 
   src = fetchFromGitea {
     domain = "git.lix.systems";
     owner = "lix-project";
     repo = "lix";
-    rev = "bc9fb560ac2d36cd317a856ee96785ea2055fbff";
-    hash = "sha256-bONRPjhk5OZdnkQZexZNJzlvwIPg31Gy7fNiwGoX3BQ=";
+    rev = "3c5f629014e92037f9e446863441bcc5ba94eae3";
+    hash = "sha256-q1afbP0uTTIFPUC4KMHbta+61saOMKQTsRbdvOs7rTw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     name = "lix-${version}";
     inherit src;
-    hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
+    hash = "sha256-aLLl8Zp9txhAxlBj55lOo25NSz0z33pg1XDdEdCppy8=";
   };
 
   updateScript = ./update-git.sh;
