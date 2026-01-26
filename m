From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python313Packages.spdx-tools: 0.8.3 -> 0.8.4
Date: Mon, 26 Jan 2026 11:58:24 +0000
Message-ID: <483963.patch.81fde0f76c5e@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/81fde0f76c5e7d556d754b2142836671d614dde3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spdx/tools-python/blob/v0.8.4/CHANGELOG.md
---
 .../python-modules/spdx-tools/default.nix          | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/spdx-tools/default.nix b/pkgs/development/python-modules/spdx-tools/default.nix
index 08458f9bb14e..d153461f16d1 100644
--- a/pkgs/development/python-modules/spdx-tools/default.nix
+++ b/pkgs/development/python-modules/spdx-tools/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  fetchpatch,
   license-expression,
   ply,
   pytestCheckHook,
@@ -19,25 +18,16 @@
 
 buildPythonPackage rec {
   pname = "spdx-tools";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spdx";
     repo = "tools-python";
     tag = "v${version}";
-    hash = "sha256-r7+RYGoq3LJYN1jYfwzb1r3fc/kL+CPd4pmGATFq8Pw=";
+    hash = "sha256-loD+YXRCEYRynOKf7Da43SA7JQVYP1IzJe2f7ssJTtI=";
   };
 
-  patches = [
-    # https://github.com/spdx/tools-python/issues/844
-    (fetchpatch {
-      name = "beartype-0.20-compat.patch";
-      url = "https://github.com/spdx/tools-python/pull/841/commits/3b13bd5af36a2b78f5c87fdbadc3f2601d2dcd8d.patch";
-      hash = "sha256-8sQNGRss4R1olsw+xGps3NICyimBxKv47TaSrCcnVhA=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
