From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quark-goldleaf: 1.0.0 -> 1.2.0
Date: Thu, 04 Dec 2025 08:54:46 +0000
Message-ID: <467778.patch.793199948539@nixpkgs.nixlore.dev>
In-Reply-To: <467778@nixpkgs.nixlore.dev>
References: <467778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467778/commits/79319994853951b7d3f803f93820c49a002f81ce
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/qu/quark-goldleaf/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qu/quark-goldleaf/package.nix b/pkgs/by-name/qu/quark-goldleaf/package.nix
index 454c94976905..e523a7f68a4b 100644
--- a/pkgs/by-name/qu/quark-goldleaf/package.nix
+++ b/pkgs/by-name/qu/quark-goldleaf/package.nix
@@ -3,7 +3,6 @@
   jdk,
   maven,
   fetchFromGitHub,
-  fetchpatch,
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
@@ -17,13 +16,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "quark-goldleaf";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "XorTroll";
     repo = "Goldleaf";
-    rev = version;
-    hash = "sha256-gagIQGOiygJ0Onm0SrkbFWaovqWX2WJNx7LpSRheCLM=";
+    tag = version;
+    hash = "sha256-ldGNtNmn7ln53JvxRkP1AMPslKH0JtSPhBkyqytSx20=";
   };
 
   sourceRoot = "${src.name}/Quark";
@@ -31,12 +30,6 @@ maven.buildMavenPackage rec {
   patches = [
     ./fix-maven-plugin-versions.patch
     ./remove-pom-jfx.patch
-    (fetchpatch {
-      name = "fix-config-path.patch";
-      url = "https://github.com/XorTroll/Goldleaf/commit/714ecc2755df9c1252615ad02cafff9c0311a739.patch";
-      hash = "sha256-4j+6uLIOdltZ4XIb3OtOzZg9ReH9660gZMMNQpHnn4o=";
-      relative = "Quark";
-    })
   ];
 
   mvnJdk = jdk';
@@ -115,7 +108,7 @@ maven.buildMavenPackage rec {
 
       or by adding the package manually to udev packages:
 
-      `services.udev.packages = [ pkgs.quark-goldleaf ];
+      `services.udev.packages = [ pkgs.quark-goldleaf ];`
     '';
     license = lib.licenses.gpl3Only;
     mainProgram = "quark-goldleaf";
