From: "GiggleSquid" <jack.connors@gigglesquid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Sun, 15 Nov 2026 13:12:52 +0000
Message-ID: <588596.patch.975b4d47a699@nixpkgs.nixlore.dev>
In-Reply-To: <588596@nixpkgs.nixlore.dev>
References: <588596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588596/commits/975b4d47a6999ed1d23fa02b6407a32c9e8a6169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07a7e08f42737fbc1a767ebebf935b52e111355e)
---
 .../python-modules/robotframework/default.nix | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
index b3abccc3e125..e94070bd9a5a 100644
--- a/pkgs/development/python-modules/robotframework/default.nix
+++ b/pkgs/development/python-modules/robotframework/default.nix
@@ -3,35 +3,49 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  docutils,
   jsonschema,
+  typing-extensions,
+  markdown,
+  pyyaml,
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "robotframework";
-  version = "7.4.2";
+  version = "7.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robotframework";
     repo = "robotframework";
-    tag = "v${version}";
-    hash = "sha256-SSjVrbe3uBqCMEUYjrk2lxHpxzdU6QK2xvEFszhT6lc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z7qJy7sUqTIIjz6nMNiCl2cBAeqsfU/O32YceryNRpY=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ jsonschema ];
+  nativeCheckInputs = [
+    docutils
+    jsonschema
+    typing-extensions
+    markdown
+    pyyaml
+  ];
 
   checkPhase = ''
+    runHook preCheck
+
     ${python.interpreter} utest/run.py
+
+    runHook postCheck
   '';
 
   meta = {
-    changelog = "https://github.com/robotframework/robotframework/blob/master/doc/releasenotes/rf-${version}.rst";
+    changelog = "https://github.com/robotframework/robotframework/blob/master/doc/releasenotes/rf-${finalAttrs.version}.rst";
     description = "Generic test automation framework";
     homepage = "https://robotframework.org/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bjornfor ];
   };
-}
+})
