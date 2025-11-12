From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchtnt-nightly: drop
Date: Wed, 12 Nov 2025 10:51:23 +0000
Message-ID: <460895.patch.a0ae3da36d21@nixpkgs.nixlore.dev>
In-Reply-To: <460895@nixpkgs.nixlore.dev>
References: <460895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460895/commits/a0ae3da36d21f90e050977267d2bd570494dd084
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtnt-nightly/default.nix       | 11 -----------
 pkgs/top-level/python-aliases.nix                     |  1 +
 pkgs/top-level/python-packages.nix                    |  2 --
 3 files changed, 1 insertion(+), 13 deletions(-)
 delete mode 100644 pkgs/development/python-modules/torchtnt-nightly/default.nix

diff --git a/pkgs/development/python-modules/torchtnt-nightly/default.nix b/pkgs/development/python-modules/torchtnt-nightly/default.nix
deleted file mode 100644
index 224295196096..000000000000
--- a/pkgs/development/python-modules/torchtnt-nightly/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ torchtnt, fetchPypi }:
-torchtnt.overridePythonAttrs rec {
-  pname = "torchtnt-nightly";
-  version = "2024.8.1";
-
-  src = fetchPypi {
-    pname = "torchtnt_nightly";
-    inherit version;
-    hash = "sha256-tRG0mvnMWGBlEUFu02ja2h549TBiIfeSMjwHMyaLZjw=";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f13fab62c9ab..09a152461df1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -458,6 +458,7 @@ mapAliases {
   TheanoWithCuda = throw "'TheanoWithCuda' has been renamed to/replaced by 'theanoWithCuda'"; # Converted to throw 2025-10-29
   TheanoWithoutCuda = throw "'TheanoWithoutCuda' has been renamed to/replaced by 'theanoWithoutCuda'"; # Converted to throw 2025-10-29
   tikzplotlib = throw "tikzplotlib was removed because it is incompatible with recent versions of matplotlib and webcolors"; # added 2025-11-11
+  torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
   treeo = throw "treeo has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ede101dea58..ba89f00430b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18780,8 +18780,6 @@ self: super: with self; {
 
   torchtnt = callPackage ../development/python-modules/torchtnt { };
 
-  torchtnt-nightly = callPackage ../development/python-modules/torchtnt-nightly { };
-
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
