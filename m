From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scuba: Add bundled passthru
Date: Tue, 01 Dec 2026 05:41:10 +0000
Message-ID: <595952.patch.8d00aa91f0fc@nixpkgs.nixlore.dev>
In-Reply-To: <595952@nixpkgs.nixlore.dev>
References: <595952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595952/commits/8d00aa91f0fc9ad6fdafeafeb622acdfbcecb8cc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scuba/package.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
index 92c9d2341855..e8d8faf2fff5 100644
--- a/pkgs/by-name/sc/scuba/package.nix
+++ b/pkgs/by-name/sc/scuba/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
-  pkgsStatic,
   fetchFromGitHub,
   python3Packages,
+  runCommand,
+  pkgsStatic,
 }:
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "scuba";
@@ -38,6 +39,28 @@ python3Packages.buildPythonPackage (finalAttrs: {
       --replace-fail "check_call([\"make\"])" "pass"
   '';
 
+  passthru.bundled =
+    let
+      # This must be built statically because scuba will execute unknown docker environments
+      # This cannot be on the Hydra eval path.
+      scubainit = pkgsStatic.rustPlatform.buildRustPackage {
+        pname = "scubainit";
+        inherit (finalAttrs) src version;
+
+        sourceRoot = "${finalAttrs.src.name}/scubainit";
+
+        cargoHash = "sha256-YUYo2B5hzzmDeNiWUC+198Qbz+JPgUJfpAqyPWAXTRA=";
+      };
+
+      sitePath = python3Packages.python.sitePackages;
+    in
+    runCommand "scuba-bundle" { inherit (finalAttrs) meta; } ''
+      cp --reflink=auto -r -- "${finalAttrs.finalPackage}" "$out"
+      chmod -R u+w -- "$out"
+
+      cp --reflink=auto -- "${scubainit}/bin/scubainit" "$out/${sitePath}/scuba/scubainit"
+    '';
+
   meta = {
     description = "Simple Container-Utilizing Build Apparatus";
     homepage = "https://github.com/JonathonReinhart/scuba";
