From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvdlib: 0.8.3 -> 0.9.0
Date: Wed, 30 Sep 2026 18:55:32 +0000
Message-ID: <568756.patch.7f81852a8fe4@nixpkgs.nixlore.dev>
In-Reply-To: <568756@nixpkgs.nixlore.dev>
References: <568756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568756/commits/7f81852a8fe4a284cbdeeb739fcd4721b2e9495d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vehemont/nvdlib/releases/tag/v0.9.0
---
 pkgs/development/python-modules/nvdlib/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nvdlib/default.nix b/pkgs/development/python-modules/nvdlib/default.nix
index 1d9f4f9f0c00..494faf5c9cc3 100644
--- a/pkgs/development/python-modules/nvdlib/default.nix
+++ b/pkgs/development/python-modules/nvdlib/default.nix
@@ -10,21 +10,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvdlib";
-  version = "0.8.3";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Vehemont";
     repo = "nvdlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FjeYJMMccao9KJMcJBKtt5QhpQEEbcPyNunj+VqMdx0=";
+    hash = "sha256-VsI9benBDlqPyAbm3Vfto4MTF+9sPpWv37DtLJYkV/0=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "version='0.8.2'," "version = '${finalAttrs.version}',"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
