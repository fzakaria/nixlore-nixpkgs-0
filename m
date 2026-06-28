From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nltk: skip failing test on darwin
Date: Sun, 28 Jun 2026 22:44:24 +0000
Message-ID: <536474.patch.b3cdd9aa6c8e@nixpkgs.nixlore.dev>
In-Reply-To: <536474@nixpkgs.nixlore.dev>
References: <536474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536474/commits/b3cdd9aa6c8e31e13a221449da3e0c083c2c5c21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a56d36b39b334e229e8071c7edca40ea4a9f097c)
---
 pkgs/development/python-modules/nltk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index f51db1e810d6..9958388f1e3d 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   pkgs,
   fetchFromGitHub,
   buildPythonPackage,
@@ -100,6 +101,11 @@ buildPythonPackage (finalAttrs: {
     "nltk/test/unit/test_downloader.py" # Touches network
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # ModuleNotFoundError: No module named '_tkinter'
+    "test_chartparser_app_uses_pickle_load_not_pickle_load_standard"
+  ];
+
   pythonImportsCheck = [ "nltk" ];
 
   passthru = {
