From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chipwhisperer: mark broken
Date: Wed, 29 Apr 2026 00:22:39 +0000
Message-ID: <514599.patch.67910025b0e1@nixpkgs.nixlore.dev>
In-Reply-To: <514599@nixpkgs.nixlore.dev>
References: <514599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514599/commits/67910025b0e134827593164af8718c3acc5fd2ee
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package requires (the unsupported) NumPy 1.26.4, and using relaxed deps causes test and functionality errors. Hopefully, once upstream migrates to NumPy 2.0, this can be re-packaged.
---
 pkgs/development/python-modules/chipwhisperer/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
index dcc446611b45..a771d220e084 100644
--- a/pkgs/development/python-modules/chipwhisperer/default.nix
+++ b/pkgs/development/python-modules/chipwhisperer/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
 
   # build
-  pythonAtLeast,
   setuptools,
   setuptools-scm,
   cython,
@@ -15,7 +14,6 @@
   ecpy,
   fastdtw,
   libusb1,
-  numpy,
   pyserial,
   tqdm,
 
@@ -108,5 +106,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/newaetech/chipwhisperer/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.krishnans2006 ];
+    broken = true; # Requires NumPy 1.26.4 (unsupported by nixpkgs)
   };
 }
