From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.luigi: fix makeWrapperArgs
Date: Tue, 18 Aug 2026 19:12:35 +0000
Message-ID: <554025.patch.2c0dc0ee2141@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/2c0dc0ee214139761208e0a00a5d34a148e61474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luigi/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
index b13cb826c42a..538da4348504 100644
--- a/pkgs/development/python-modules/luigi/default.nix
+++ b/pkgs/development/python-modules/luigi/default.nix
@@ -43,7 +43,12 @@ buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   # This enables accessing modules stored in cwd
-  makeWrapperArgs = [ "--prefix PYTHONPATH . :" ];
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    "."
+    ":"
+  ];
 
   meta = {
     description = "Python package that helps you build complex pipelines of batch jobs";
