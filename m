From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] accelergy: add updateScript
Date: Thu, 29 Jan 2026 22:58:15 +0000
Message-ID: <485163.patch.fe1a24bb0e0c@nixpkgs.nixlore.dev>
In-Reply-To: <485163@nixpkgs.nixlore.dev>
References: <485163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485163/commits/fe1a24bb0e0cac03363049977ad134ec53c474a3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accelergy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
index f151bbe41e0f..e79178ccbc27 100644
--- a/pkgs/by-name/ac/accelergy/package.nix
+++ b/pkgs/by-name/ac/accelergy/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  unstableGitUpdater,
 }:
 
 python3Packages.buildPythonApplication {
@@ -26,6 +27,11 @@ python3Packages.buildPythonApplication {
     pyfiglet
   ];
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    tagFormat = "v*";
+  };
+
   meta = {
     description = "Architecture-level energy/area estimator for accelerator designs";
     license = lib.licenses.mit;
