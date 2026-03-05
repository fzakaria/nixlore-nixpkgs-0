From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-notify: 0.2.1 -> 0.2.2 + clean + adopt
Date: Thu, 05 Mar 2026 15:41:20 +0000
Message-ID: <496919.patch.6ad580001a68@nixpkgs.nixlore.dev>
In-Reply-To: <496919@nixpkgs.nixlore.dev>
References: <496919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496919/commits/6ad580001a68808425f50d782f209df4425f8957
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/notify.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/notify.nix b/pkgs/applications/audio/mopidy/notify.nix
index 7e98225d1413..a3147bf4651e 100644
--- a/pkgs/applications/audio/mopidy/notify.nix
+++ b/pkgs/applications/audio/mopidy/notify.nix
@@ -1,19 +1,20 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   pythonPackages,
   mopidy,
 }:
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-notify";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "Mopidy-Notify";
-    hash = "sha256-8FT4O4k0wEsdHA1vJaOW9UamJ3QLyO47HwL5XcSU3Pc=";
+  src = fetchFromGitHub {
+    owner = "phijor";
+    repo = "mopidy-notify";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oAOJvonDDmtpmzgu8Y+BczuLYpfrVlwASIFOW7rhZ94=";
   };
 
   build-system = [
@@ -37,6 +38,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/phijor/mopidy-notify";
     description = "Mopidy extension for showing desktop notifications on track change";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.nim65s ];
   };
 })
