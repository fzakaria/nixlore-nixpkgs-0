From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyvips: skip performance benchmarking
Date: Sun, 28 Dec 2025 20:18:27 +0000
Message-ID: <474875.patch.ca36574faa0f@nixpkgs.nixlore.dev>
In-Reply-To: <474875@nixpkgs.nixlore.dev>
References: <474875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474875/commits/ca36574faa0f68dd132acabe128457ae726360f6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvips/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index 5f03e35f6bb8..8bc7e45bbefa 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -63,6 +63,10 @@ buildPythonPackage rec {
     "test_progress"
   ];
 
+  disabledTestPaths = [
+    "tests/perf"
+  ];
+
   pythonImportsCheck = [ "pyvips" ];
 
   meta = {
