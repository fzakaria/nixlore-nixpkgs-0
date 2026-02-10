From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.facedancer: mark broken for python 3.14
Date: Tue, 10 Feb 2026 22:33:10 +0000
Message-ID: <489229.patch.894fbae78619@nixpkgs.nixlore.dev>
In-Reply-To: <489229@nixpkgs.nixlore.dev>
References: <489229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489229/commits/894fbae786197473378379be22753e4ac530ed06
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/facedancer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
index 71b7c3c2bb23..5acf39ec616a 100644
--- a/pkgs/development/python-modules/facedancer/default.nix
+++ b/pkgs/development/python-modules/facedancer/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   pyusb,
   pyserial,
   prompt-toolkit,
@@ -53,5 +54,7 @@ buildPythonPackage rec {
       mog
       carlossless
     ];
+    # https://github.com/greatscottgadgets/facedancer/issues/172
+    broken = pythonAtLeast "3.14";
   };
 }
