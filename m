From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixVersions.nix_2_35: 2.35.5 -> 2.35.6
Date: Tue, 10 Nov 2026 16:26:38 +0000
Message-ID: <586229.patch.8ea8292d12d5@nixpkgs.nixlore.dev>
In-Reply-To: <586229@nixpkgs.nixlore.dev>
References: <586229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586229/commits/8ea8292d12d59c30408822726c366348c961d7e3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly an installer regression fix release, although it also includes [1],
which addresses regressions from 2.32 and 2.35 related to "lazy-ish" paths.

[1]: https://github.com/NixOS/nix/pull/16787

(cherry picked from commit 5364d7e065095fd5e62e36f3f3d23efd2cbc7219)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 80d7bc293705..f6424e30408a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -213,14 +213,14 @@ lib.makeExtensible (
 
       nixComponents_2_35 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.35.5";
+          version = "2.35.6";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_35";
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
             tag = version;
-            hash = "sha256-SDSmfEcnZjAf9pz1TPRyzETrWuWTetzwRXSdZLTGVLg=";
+            hash = "sha256-9Rv764+TAhZ0mNbjkReNOBHraHHNuMgqILvPi4HHS2c=";
           };
         }).appendPatches
           [ ];
