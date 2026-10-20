From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywizlight: 0.6.6 -> 0.6.3
Date: Tue, 20 Oct 2026 00:57:35 +0000
Message-ID: <576178.patch.9a2daed1c984@nixpkgs.nixlore.dev>
In-Reply-To: <576178@nixpkgs.nixlore.dev>
References: <576178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576178/commits/9a2daed1c98418bac93f82900daca5e5e93bc907
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pywizlight 0.6.4 turned `wizlight.state` into a list of PilotParser
objects for multi-zone bulbs. The wiz component in Home Assistant, the
only user in nixpkgs, still expects a single PilotParser, so with 0.6.6
every WiZ entity fails to set up:

  Error while setting up wiz platform for light: 'list' object has no
  attribute 'get_brightness'

Home Assistant pins pywizlight==0.6.3 and closed its bump PRs until
dual-zone support lands (home-assistant/core#177502). Go back to 0.6.3
and keep the bot from bumping it again until then.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../development/python-modules/pywizlight/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywizlight/default.nix b/pkgs/development/python-modules/pywizlight/default.nix
index 10fc39a86cdf..5b5307a02ca8 100644
--- a/pkgs/development/python-modules/pywizlight/default.nix
+++ b/pkgs/development/python-modules/pywizlight/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywizlight";
-  version = "0.6.6";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbidy";
     repo = "pywizlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rfrmsfotCHqwKUiqC0NO7kvv/oKODwxZi4AjvJQCXlM=";
+    hash = "sha256-rCoWdqvFLSLNBAHeFJ6f9kZpIg4WyE8VJLpmsYl+gJM=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +42,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pywizlight" ];
 
+  passthru = {
+    # 0.6.4 made `wizlight.state` a list (multi-zone bulbs), which the wiz
+    # component of Home Assistant, the only user, can't handle yet; update
+    # once its manifest requires >= 0.6.4 (home-assistant/core#177502)
+    skipBulkUpdate = true; # nixpkgs-update: no auto update
+  };
+
   meta = {
     description = "Python connector for WiZ light bulbs";
     homepage = "https://github.com/sbidy/pywizlight";
