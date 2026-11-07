From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdoc3: fix tests with markdown 3.10.3
Date: Sat, 07 Nov 2026 17:46:25 +0000
Message-ID: <584602.patch.f05b256a1380@nixpkgs.nixlore.dev>
In-Reply-To: <584602@nixpkgs.nixlore.dev>
References: <584602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584602/commits/f05b256a1380f8835badefc708f64e90c670f8aa
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/pdoc3/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index c9d7f11aa6af..d12b156ed0c3 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   mako,
   markdown,
   setuptools-scm,
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-I8EPsjwA9dHOLvM2Oa4dbtB0N4dVczeGfzk+BVyfBcQ=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-setext-headers-with-markdown-3.10.3.patch";
+      url = "https://github.com/pdoc3/pdoc/commit/2aaba16a50be488f2939e98dc9b0c0a995c262a3.patch?full_index=1";
+      hash = "sha256-y5ja7qini/qcllMVWfw/iOtkMogFKX+5owVgoIGBNlQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "'setuptools_git'," ""
