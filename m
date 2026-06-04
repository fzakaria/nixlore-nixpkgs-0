From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.executor: migrate from rec to finalAttrs
Date: Thu, 04 Jun 2026 19:10:00 +0000
Message-ID: <528079.patch.bfe66c1052b2@nixpkgs.nixlore.dev>
In-Reply-To: <528079@nixpkgs.nixlore.dev>
References: <528079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528079/commits/bfe66c1052b242651696f7d8abb488a0bd49152f
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executor/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
index 94629f6b0f43..dd057870b7c1 100644
--- a/pkgs/development/python-modules/executor/default.nix
+++ b/pkgs/development/python-modules/executor/default.nix
@@ -14,7 +14,7 @@
   virtualenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "executor";
   version = "23.2";
   pyproject = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "xolox";
     repo = "python-executor";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Gjv+sUtnP11cM8GMGkFzXHVx0c2XXSU56L/QwoQxINc=";
   };
 
@@ -59,11 +59,11 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/xolox/python-executor/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/xolox/python-executor/blob/${finalAttrs.version}/CHANGELOG.rst";
     description = "Programmer friendly subprocess wrapper";
     mainProgram = "executor";
     homepage = "https://github.com/xolox/python-executor";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eyjhb ];
   };
-}
+})
