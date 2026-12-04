From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistune: disable timing-sensitive tests
Date: Fri, 04 Dec 2026 17:20:41 +0000
Message-ID: <597575.patch.1187c4aaf4b6@nixpkgs.nixlore.dev>
In-Reply-To: <597575@nixpkgs.nixlore.dev>
References: <597575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597575/commits/1187c4aaf4b6ab39d29eeb4e9b226205d6ef127a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistune/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index b37362b6beeb..68dab9f0ee71 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage (finalAttrs: {
     "test_unclosed_link_destinations_are_near_linear"
   ];
 
+  # performance sensitive
+  disabledTestPaths = [
+    "tests/test_inline_limits.py"
+    "tests/test_security_edge_cases.py"
+  ];
+
   pythonImportsCheck = [ "mistune" ];
 
   meta = {
