From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/ctrl-os: drop
Date: Sat, 10 Jan 2026 19:39:30 +0000
Message-ID: <478793.patch.2967d4ffe071@nixpkgs.nixlore.dev>
In-Reply-To: <478793@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793/commits/2967d4ffe0716ce7c74a45d64014c26d7b3a5767
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                         | 12 ------------
 pkgs/by-name/cy/cyclonedx-cli/package.nix         |  6 ++++--
 pkgs/by-name/cy/cyclonedx-python/package.nix      |  4 +++-
 pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix |  4 ++--
 4 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 28a2189c5d2b..baa945e20841 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -177,18 +177,6 @@ with lib.maintainers;
     shortName = "Cosmopolitan";
   };
 
-  ctrl-os = {
-    # Existing members may approve additions.
-    members = [
-      blitz
-      messemar
-      flyfloh
-    ];
-
-    scope = "Team of Cyberus Technology employees that maintain packages relevant to CTRL-OS";
-    shortName = "CTRL-OS";
-  };
-
   cuda = {
     github = "cuda-maintainers";
   };
diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
index 857cfd9976ee..448f1c7c5506 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-cli/package.nix
@@ -33,8 +33,10 @@ buildDotnetModule rec {
     description = "CycloneDX CLI tool for SBOM analysis, merging, diffs and format conversions";
     homepage = "https://github.com/CycloneDX/cyclonedx-cli";
     changelog = "https://github.com/CycloneDX/cyclonedx-cli/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ thillux ];
-    teams = [ lib.teams.ctrl-os ];
+    maintainers = with lib.maintainers; [
+      blitz
+      thillux
+    ];
     license = lib.licenses.asl20;
     platforms = with lib.platforms; (linux ++ darwin);
     mainProgram = "cyclonedx";
diff --git a/pkgs/by-name/cy/cyclonedx-python/package.nix b/pkgs/by-name/cy/cyclonedx-python/package.nix
index 7001e6e3ade6..436dcd275583 100644
--- a/pkgs/by-name/cy/cyclonedx-python/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-python/package.nix
@@ -37,7 +37,9 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/CycloneDX/cyclonedx-python";
     changelog = "https://github.com/CycloneDX/cyclonedx-python/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.ctrl-os ];
+    maintainers = with lib.maintainers; [
+      blitz
+    ];
     mainProgram = "cyclonedx-py";
   };
 }
diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index 3606d87418f8..035fa814b072 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -140,8 +140,8 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     description = "Sample UEFI firmware for Cloud Hypervisor and KVM";
     homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
     license = lib.licenses.bsd2;
-    teams = with lib.teams; [
-      ctrl-os
+    maintainers = with lib.maintainers; [
+      messemar
     ];
     broken = stdenv.hostPlatform.isDarwin;
   };
