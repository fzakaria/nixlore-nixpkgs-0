From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xcaplib: 2.0.1-unstable-2025-03-20 -> 2.0.2
Date: Fri, 23 Jan 2026 20:19:33 +0000
Message-ID: <483164.patch.c80822298fcd@nixpkgs.nixlore.dev>
In-Reply-To: <483164@nixpkgs.nixlore.dev>
References: <483164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483164/commits/c80822298fcd206277f8abc00eef9a874a66e44a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AGProjects/python3-xcaplib/releases/tag/2.0.2

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/python-modules/xcaplib/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
index 33f7607b6a3b..344b19043a17 100644
--- a/pkgs/development/python-modules/xcaplib/default.nix
+++ b/pkgs/development/python-modules/xcaplib/default.nix
@@ -6,20 +6,18 @@
   lxml,
   twisted,
   python3-application,
-  unstableGitUpdater,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "xcaplib";
-  # latest commit is needed for python 3.13 compat.
-  version = "2.0.1-unstable-2025-03-20";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-xcaplib";
-    rev = "925846f2520d823f0b83279ceca6202808a4ca4f";
-    hash = "sha256-8EtXwHMQcPzPfP8JpB6gTV7PADHz+bJIJMhvR3DkPkk=";
+    tag = finalAttrs.version;
+    hash = "sha256-/htvXj9rLlJxcgJoUh4OG8PcCVIJ46ghzzqLZicONVc=";
   };
 
   build-system = [
@@ -37,8 +35,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "xcaplib" ];
 
-  passthru.updateScript = unstableGitUpdater { };
-
   meta = {
     description = "XCAP (RFC4825) client library";
     homepage = "https://github.com/AGProjects/python3-xcaplib";
@@ -47,4 +43,4 @@ buildPythonPackage {
     maintainers = [ lib.maintainers.ethancedwards8 ];
     mainProgram = "xcapclient3";
   };
-}
+})
