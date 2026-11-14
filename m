From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdiag: 2.9.4 -> 2.10.1
Date: Sat, 14 Nov 2026 11:12:34 +0000
Message-ID: <588087.patch.bf0a20be526f@nixpkgs.nixlore.dev>
In-Reply-To: <588087@nixpkgs.nixlore.dev>
References: <588087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588087/commits/bf0a20be526fd0511397afcb123028c11888745b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/farrokhi/dnsdiag/releases/tag/v2.10.1
---
 pkgs/by-name/dn/dnsdiag/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdiag/package.nix b/pkgs/by-name/dn/dnsdiag/package.nix
index 35a5eac422d3..e39f4bf55e1b 100644
--- a/pkgs/by-name/dn/dnsdiag/package.nix
+++ b/pkgs/by-name/dn/dnsdiag/package.nix
@@ -6,17 +6,20 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "dnsdiag";
-  version = "2.9.4";
+  version = "2.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "farrokhi";
     repo = "dnsdiag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R/yv3cPohMQ+DoUj1cvm96Ts2+QFy+SQQoji+HADf8U=";
+    hash = "sha256-x8XuSTxN2rfdaPQEZFu3x3npvmCOma+PwEnD3qopDJY=";
   };
 
-  pythonRelaxDeps = [ "cryptography" ];
+  pythonRelaxDeps = [
+    "cryptography"
+    "dnspython"
+  ];
 
   build-system = with python3.pkgs; [ setuptools ];
 
@@ -26,7 +29,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     cymruwhois
     dnspython
     h2
-    httpx
+    httpx2
   ];
 
   # Project has no tests
