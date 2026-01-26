From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python314Packages.uqbar: disable failing tests on python 3.14
Date: Mon, 26 Jan 2026 00:24:53 +0000
Message-ID: <483815.patch.36a8284c4065@nixpkgs.nixlore.dev>
In-Reply-To: <483815@nixpkgs.nixlore.dev>
References: <483815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483815/commits/36a8284c406533d47401a2625612b6fae539e7bb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uqbar/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index 3de66296c37c..0e0c0ad38680 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -63,6 +63,11 @@ buildPythonPackage rec {
   ++ lib.optional (pythonAtLeast "3.12") [
     # https://github.com/josiah-wolf-oberholtzer/uqbar/issues/93
     "objects.get_vars"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/josiah-wolf-oberholtzer/uqbar/issues/106
+    "test_04"
+    "SummarizingClassDocumenter"
   ];
 
   pythonImportsCheck = [ "uqbar" ];
