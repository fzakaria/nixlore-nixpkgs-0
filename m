From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-bibtex: fix tests broken by docutils 0.22
Date: Sun, 03 May 2026 14:57:11 +0000
Message-ID: <516126.patch.a5a9158c5ca3@nixpkgs.nixlore.dev>
In-Reply-To: <516126@nixpkgs.nixlore.dev>
References: <516126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516126/commits/a5a9158c5ca329711bd7280b678cf7310bd20e0c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-bibtex/default.nix      | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-bibtex/default.nix b/pkgs/development/python-modules/sphinxcontrib-bibtex/default.nix
index 97d6939c7185..726a34052653 100644
--- a/pkgs/development/python-modules/sphinxcontrib-bibtex/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-bibtex/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   docutils,
   oset,
@@ -24,6 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-sT23DkIfJcb3cFBFdL31RRzlDoJRcCUYIdpUVuYjGuo=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-tests-docutils-0.22.diff";
+      url = "https://github.com/mcmtroffaes/sphinxcontrib-bibtex/commit/20781600dad48fdfee91353c821597690bfe5f54.diff?full_index=1";
+      hash = "sha256-Ia/ng3yUfhLueEB/n+CW51w/UWfzRhrv/5//Mq2OJ0M=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
