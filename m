From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] badkeys: 0.0.19 -> 0.0.20
Date: Mon, 31 Aug 2026 19:57:44 +0000
Message-ID: <558520.patch.807bf9e8200d@nixpkgs.nixlore.dev>
In-Reply-To: <558520@nixpkgs.nixlore.dev>
References: <558520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558520/commits/807bf9e8200d5804901ffd088c3c816064788761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/badkeys/badkeys/releases/tag/v0.0.20

Always provide all optional features, because it is annoying to do the
concat locally.
---
 pkgs/by-name/ba/badkeys/package.nix | 40 ++++++++++-------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 1f8daee3b6e5..64083676bc6d 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -4,49 +4,37 @@
   fetchFromGitHub,
   python3Packages,
   testers,
-  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "badkeys";
-  version = "0.0.19";
+  version = "0.0.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "badkeys";
     repo = "badkeys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i6wKe3djZL2tHjq3UrC+edU6Gz8EYSXSUry61BaI0v4=";
+    hash = "sha256-cefoHPajW9sZXsGCehk4pW4J32AASCxYnaAVOi9q4Yw=";
   };
 
-  patches = [
-    # TODO: remove on version > 0.0.19
-    (fetchpatch2 {
-      name = "Adapt-tests-for-rsainvalid-check-for-latest-Python-c.patch";
-      url = "https://github.com/badkeys/badkeys/commit/0bdcc68378bf389aebcc714b8c24de1c8a88a4e9.patch?full_index=1";
-      hash = "sha256-K0AsRNxfDQ/qC7abt0rr8tKNP9cfvWJ75DscdyoxF08=";
-    })
-    (fetchpatch2 {
-      name = "Add-test-for-Diffie-Hellman-DH-key.patch";
-      url = "https://github.com/badkeys/badkeys/commit/4e16c47dc79dd98865f4e3ec4b981306630a57a3.patch?full_index=1";
-      hash = "sha256-6F4lfUOmSkCF4XuiPwnJGD2RrxT5/jsillAyW9vzXMw=";
-    })
-  ];
-
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
   ];
 
-  dependencies = with python3Packages; [
-    cryptography
-    gmpy2
-  ];
-
-  optional-dependencies = with python3Packages; [
-    dnspython
-    paramiko
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      cryptography
+      gmpy2
+    ]
+    ++ lib.concatAttrValues (finalAttrs.passthru.optional-dependencies);
+
+  optional-dependencies = with python3Packages; {
+    ssh = [ paramiko ];
+    dkim = [ dnspython ];
+  };
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
