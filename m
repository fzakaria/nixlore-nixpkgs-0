From: "Matthew Turney" <pho3nixf1re@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{2,3}Packages.localstack-ext: build error due to missing dependencies
Date: Sat, 07 Mar 2026 18:24:59 +0000
Message-ID: <497663.patch.776e3672eef1@nixpkgs.nixlore.dev>
In-Reply-To: <497663@nixpkgs.nixlore.dev>
References: <497663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497663/commits/776e3672eef113cac43707ca7355d77d6544ac94
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wip
---
 .../python-modules/localstack-ext/default.nix          | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index 2eda9e086882..0bf12ed5742e 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   setuptools-scm,
+  click,
   dill,
   dnslib,
   dnspython,
@@ -11,10 +12,13 @@
   pyaes,
   pyjwt,
   pyotp,
+  python-dateutil,
   python-jose,
+  pyyaml,
   requests,
-  python-dateutil,
+  rich,
   tabulate,
+  semver,
 
   # use for testing promoted localstack
   pkgs,
@@ -43,6 +47,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    click
     dill
     dnslib
     dnspython
@@ -52,8 +57,11 @@ buildPythonPackage rec {
     pyotp
     python-dateutil
     python-jose
+    pyyaml
     requests
+    rich
     tabulate
+    semver
   ]
   ++ python-jose.optional-dependencies.cryptography;
 
