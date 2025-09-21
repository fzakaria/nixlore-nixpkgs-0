From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pick-colour-picker: use standard version number, add updateScript
Date: Sun, 21 Sep 2025 02:05:39 +0000
Message-ID: <444835.patch.8bc01291dc02@nixpkgs.nixlore.dev>
In-Reply-To: <444835@nixpkgs.nixlore.dev>
References: <444835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444835/commits/8bc01291dc0218a698a2e174979c4acc75cc96a2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents spurious robot PRs.
---
 pkgs/by-name/pi/pick-colour-picker/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pick-colour-picker/package.nix b/pkgs/by-name/pi/pick-colour-picker/package.nix
index f5a7964fcd58..013fd4025f13 100644
--- a/pkgs/by-name/pi/pick-colour-picker/package.nix
+++ b/pkgs/by-name/pi/pick-colour-picker/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   python3Packages,
   glib,
   gtk3,
@@ -10,7 +11,7 @@
 
 python3Packages.buildPythonPackage {
   pname = "pick-colour-picker";
-  version = "unstable-2022-05-08";
+  version = "1.5.0-unstable-2022-05-08";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -45,6 +46,10 @@ python3Packages.buildPythonPackage {
 
   pythonImportsCheck = [ "pick" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     homepage = "https://kryogenix.org/code/pick/";
     license = licenses.mit;
