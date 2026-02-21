From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.everett: fix build
Date: Sat, 21 Feb 2026 18:47:54 +0000
Message-ID: <492836.patch.c1e127a749c8@nixpkgs.nixlore.dev>
In-Reply-To: <492836@nixpkgs.nixlore.dev>
References: <492836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492836/commits/c1e127a749c80c6bedafb4f7ca6cf203e4a9ebf7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/everett/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/everett/default.nix b/pkgs/development/python-modules/everett/default.nix
index 7fed6d7e143d..bb1cf6d53a63 100644
--- a/pkgs/development/python-modules/everett/default.nix
+++ b/pkgs/development/python-modules/everett/default.nix
@@ -6,6 +6,7 @@
   pytestCheckHook,
   pyyaml,
   setuptools,
+  setuptools-scm,
   sphinx,
 }:
 
@@ -21,7 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-5cjPV2pt2x8RmaGWTRWeX3Nb1QeDd7245FZ0tEmYCSk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     configobj
