From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.autopage: disable failing test on Darwin
Date: Tue, 03 Feb 2026 18:46:36 +0000
Message-ID: <486641.patch.626c98f3fab9@nixpkgs.nixlore.dev>
In-Reply-To: <486641@nixpkgs.nixlore.dev>
References: <486641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486641/commits/626c98f3fab98ddffd2c8d18c7ef93ff5c5605d0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autopage/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/autopage/default.nix b/pkgs/development/python-modules/autopage/default.nix
index 58f1a6d13250..c2ded3eb134c 100644
--- a/pkgs/development/python-modules/autopage/default.nix
+++ b/pkgs/development/python-modules/autopage/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -29,6 +30,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ fixtures.optional-dependencies.streams;
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # https://github.com/zaneb/autopage/issues/7
+    "test_end_to_end"
+  ];
+
   pythonImportsCheck = [ "autopage" ];
 
   meta = {
