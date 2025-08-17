From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] packages-config.nix: only use to remove packages from search
Date: Sun, 17 Aug 2025 16:03:53 +0000
Message-ID: <434501.patch.04948a4253fe@nixpkgs.nixlore.dev>
In-Reply-To: <434501@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501/commits/04948a4253fe5d4ff52852f753dfe01554764d27
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 6f605684ff0e..53efa0c44601 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -3,13 +3,9 @@
   # Ensures no aliases are in the results.
   allowAliases = false;
 
-  # Enable recursion into attribute sets that nix-env normally doesn't look into
-  # so that we can get a more complete picture of the available packages for the
-  # purposes of the index.
+  # Remove Packages sets that we don't want to have appear on search.nixos.org and the index.
   packageOverrides =
-    super:
-    with super;
-    lib.mapAttrs (_: set: recurseIntoAttrs set) {
+    super: with super; {
       # minimal-bootstrap packages aren't used for anything but bootstrapping our
       # stdenv. They should not be used for any other purpose and therefore not
       # show up in search results or repository tracking services that consume our
