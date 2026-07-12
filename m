From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.svgdigitizer: relax deps on astropy to allow building
Date: Sun, 12 Jul 2026 21:20:28 +0000
Message-ID: <541205.patch.dfc8eaa13213@nixpkgs.nixlore.dev>
In-Reply-To: <541205@nixpkgs.nixlore.dev>
References: <541205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541205/commits/dfc8eaa1321362e2e13b91a8efde20b7335e4cbe
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/echemdb/svgdigitizer/issues/298
---
 pkgs/development/python-modules/svgdigitizer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 704a6bdb784d..7c004c5eb310 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -42,6 +42,11 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  # https://github.com/echemdb/svgdigitizer/issues/298
+  pythonRelaxDeps = [
+    "astropy"
+  ];
+
   dependencies = [
     astropy
     click
