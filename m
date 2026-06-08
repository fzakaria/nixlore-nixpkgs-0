From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnmplib: disable on python >=3.12
Date: Mon, 08 Jun 2026 10:07:34 +0000
Message-ID: <492283.c4647766899@nixpkgs.nixlore.dev>
In-Reply-To: <492283@nixpkgs.nixlore.dev>
References: <492283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492283#issuecomment-4647766899
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just add pyasyncore as pysnmplip dependency for python3.12 and newer:

``` patch
diff --git a/pkgs/development/python-modules/pysnmplib/default.nix b/pkgs/development/python-modules/pysnmplib/default.nix
index 5a5f3fd2ca9c..3107bf51d9f2 100644
--- a/pkgs/development/python-modules/pysnmplib/default.nix
+++ b/pkgs/development/python-modules/pysnmplib/default.nix
@@ -6,6 +6,8 @@
   pycryptodomex,
   pysnmp-pyasn1,
   pysnmp-pysmi,
+  pythonAtLeast,
+  pyasyncore,
 }:

 buildPythonPackage rec {
@@ -26,6 +28,9 @@ buildPythonPackage rec {
     pysnmp-pysmi
     pysnmp-pyasn1
     pycryptodomex
+  ]
+  ++ lib.optionals (pythonAtLeast "3.12") [
+    pyasyncore
   ];

   # Module has no test, examples are used for testing
```
