From: "vaw" <git@nlih.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khard: 0.20.1 -> 0.22.0
Date: Fri, 02 Oct 2026 21:00:50 +0000
Message-ID: <569580.patch.adcd539dfbff@nixpkgs.nixlore.dev>
In-Reply-To: <569580@nixpkgs.nixlore.dev>
References: <569580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569580/commits/adcd539dfbffd069320535b215895c2b6bd5551d
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khard/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kh/khard/package.nix b/pkgs/by-name/kh/khard/package.nix
index 5adfdb61364e..395b802e81ec 100644
--- a/pkgs/by-name/kh/khard/package.nix
+++ b/pkgs/by-name/kh/khard/package.nix
@@ -3,29 +3,21 @@
   stdenv,
   python3,
   fetchFromGitHub,
-  fetchpatch,
   versionCheckHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "khard";
-  version = "0.20.1";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lucc";
     repo = "khard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ZKLOwoAzY36htMzMLpdwn1Xo34rGe56+TFuHRfFB9Q=";
+    hash = "sha256-fBfnKxluEYzlqwoXZ+hClLtayfjTzATkqc/1JN7nwIo=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/lucc/khard/commit/4e07412b8870f210409077a925d74ae47152a80c.patch";
-      hash = "sha256-tApB1xYLBHV/XQ73ITJjKxCjOz6DNPDsKXn8f7KQZRc=";
-    })
-  ];
-
   build-system = with python3.pkgs; [
     setuptools
     setuptools-scm
