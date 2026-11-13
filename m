From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.scikit-rf: add optional dependencies to check inputs
Date: Fri, 13 Nov 2026 19:53:09 +0000
Message-ID: <587817.patch.fb3c035d306a@nixpkgs.nixlore.dev>
In-Reply-To: <587817@nixpkgs.nixlore.dev>
References: <587817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587817/commits/fb3c035d306aff31c421799bd877903d15a277b5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-rf/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index 4c3f1039c65e..eb6e20d8ba6d 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -69,14 +69,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-mock
-    matplotlib
-    pyvisa-py
-    openpyxl
-    networkx
     pytestCheckHook
     pytest-cov-stub
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pytestFlags = [ "-Wignore::pytest.PytestUnraisableExceptionWarning" ];
 
