From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixVersions.latest: 2.35.6 -> 2.36.0
Date: Thu, 19 Nov 2026 22:45:27 +0000
Message-ID: <590643.patch.630d015caca0@nixpkgs.nixlore.dev>
In-Reply-To: <590643@nixpkgs.nixlore.dev>
References: <590643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590643/commits/630d015caca0160317b7ec234497983429359f04
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 7b2024a3dc0f..e55d7dacd633 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -205,6 +205,22 @@ lib.makeExtensible (
 
       nix_2_35 = addTests "nix_2_35" self.nixComponents_2_35.nix-everything;
 
+      nixComponents_2_36 =
+        (nixDependencies.callPackage ./modular/packages.nix rec {
+          version = "2.36.0";
+          inherit teams;
+          otherSplices = generateSplicesForNixComponents "nixComponents_2_36";
+          src = removeFunctionalTests commonDisabledTests (fetchFromGitHub {
+            owner = "NixOS";
+            repo = "nix";
+            tag = version;
+            hash = "sha256-dAZ9r19Uly7v21BFV4oZvHo3cLCXIRlkDCzVhQJ+M+A=";
+          });
+        }).appendPatches
+          [ ];
+
+      nix_2_36 = addTests "nix_2_36" self.nixComponents_2_36.nix-everything;
+
       nixComponents_git =
         let
           src = fetchFromGitHub {
@@ -224,7 +240,7 @@ lib.makeExtensible (
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
-      latest = self.nix_2_35;
+      latest = self.nix_2_36;
 
       # Read ./README.md before bumping a major release
       stable = addFallbackPathsCheck self.nix_2_35;
