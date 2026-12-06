From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/53] python3Packages.breezy: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:44 +0000
Message-ID: <598188.patch.212d5ed529c8@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/212d5ed529c80a101b71b502c733636eeed023c8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/breezy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/breezy/default.nix b/pkgs/development/python-modules/breezy/default.nix
index 396766f72055..352f98bd0348 100644
--- a/pkgs/development/python-modules/breezy/default.nix
+++ b/pkgs/development/python-modules/breezy/default.nix
@@ -25,6 +25,7 @@
   setuptools-gettext,
   setuptools-rust,
   testers,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -109,6 +110,8 @@ buildPythonPackage rec {
   ];
 
   passthru = {
+
+    updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
     tests.version = testers.testVersion {
       package = breezy;
       command = "HOME=$TMPDIR brz --version";
