From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] openjfx: 17.0.11+3 -> 21.0.3+2
Date: Mon, 05 Jan 2026 20:59:37 +0000
Message-ID: <477278.patch.2e192bdd07b0@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/2e192bdd07b02908aa25be007eb2d19dcc930ce5
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjfx17 requires gradle_7, which is EOL and marked insecure. This is a
pretty good argument for not leaving the default openjfx pointing to
openjfx17.

(cherry picked from commit 0b28f9aad80d07549a18ab6185100cb8dfe7dd80)
---
 pkgs/by-name/op/openjfx/package.nix | 2 +-
 pkgs/top-level/all-packages.nix     | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index b561775f4e3e..2a2f5cfd8f49 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -1,5 +1,5 @@
 {
-  featureVersion ? "17",
+  featureVersion ? "21",
 
   lib,
   stdenv,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73c27ab1ca5c..98cb9286e70e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4928,8 +4928,8 @@ with pkgs;
     inherit (emacs.pkgs.melpaStablePackages) irony;
   };
 
-  openjfx17 = openjfx;
-  openjfx21 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "21"; };
+  openjfx17 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "17"; };
+  openjfx21 = openjfx;
   openjfx25 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "25"; };
 
   openjdk8-bootstrap = javaPackages.compiler.openjdk8-bootstrap;
