From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.emsutil: use unstable version in update script
Date: Wed, 05 Aug 2026 06:08:18 +0000
Message-ID: <549402.patch.addb85bf782b@nixpkgs.nixlore.dev>
In-Reply-To: <549402@nixpkgs.nixlore.dev>
References: <549402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549402/commits/addb85bf782b622974c19a6903c4f0dbbff49aec
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emsutil/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
index c33ac5646c7b..b7d315d28144 100644
--- a/pkgs/development/python-modules/emsutil/default.nix
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # build-system
   hatchling,
@@ -51,6 +52,11 @@ buildPythonPackage (finalAttrs: {
     "emsutil"
   ];
 
+  # TODO: remove after new release (>0.8.3)
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Utilities for the EMerge software suite";
     homepage = "https://github.com/FennisRobert/emsutil";
