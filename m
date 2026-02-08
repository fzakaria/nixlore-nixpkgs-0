From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octoprint: 1.11.5 -> 1.11.6
Date: Sun, 08 Feb 2026 20:57:37 +0000
Message-ID: <488462.patch.86b3c120f05d@nixpkgs.nixlore.dev>
In-Reply-To: <488462@nixpkgs.nixlore.dev>
References: <488462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488462/commits/86b3c120f05def01b1dba0d46e3a990c9a5bbdee
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: #488123
fixes: CVE-2026-23892

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit 5049f056a97cc7b1d12a07d379b470567bec2527)
---
 pkgs/by-name/oc/octoprint/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index d3b88d7dff0b..59a4c784a76d 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -92,14 +92,14 @@ let
       (self: super: {
         octoprint = self.buildPythonPackage rec {
           pname = "OctoPrint";
-          version = "1.11.5";
+          version = "1.11.6";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint";
             rev = version;
-            hash = "sha256-mGEKmmtLOYwqx8ezienZz6aaEmYGJkKKuyenq4rqarg=";
+            hash = "sha256-iCxxfW5mPYoOfdsBxeAp+kUFU9hMHq+2RcGekITyMFI=";
           };
 
           propagatedBuildInputs =
@@ -160,6 +160,7 @@ let
           nativeCheckInputs = with self; [
             ddt
             mock
+            time-machine
             pytestCheckHook
           ];
 
