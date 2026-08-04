From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] python3Packages.stestr: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:03 +0000
Message-ID: <549305.patch.fa2cabe9a2a5@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/fa2cabe9a2a58ecb593ec438571df46a263d7ce1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stestr/tests.nix           | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/stestr/tests.nix b/pkgs/development/python-modules/stestr/tests.nix
index 6ea09baeadd9..5760fce30d09 100644
--- a/pkgs/development/python-modules/stestr/tests.nix
+++ b/pkgs/development/python-modules/stestr/tests.nix
@@ -1,4 +1,10 @@
-{ buildPythonPackage, stestr }:
+{
+  buildPythonPackage,
+  stestr,
+  stestrCheckHook,
+  writableTmpDirAsHomeHook,
+  ddt,
+}:
 
 buildPythonPackage {
   pname = "stestr-tests";
@@ -11,10 +17,14 @@ buildPythonPackage {
     pythonOutputDistPhase() { touch $dist; }
   '';
 
-  nativeCheckInputs = [ stestr ];
+  nativeCheckInputs = [
+    stestrCheckHook
+    writableTmpDirAsHomeHook
+    ddt
+  ];
 
-  checkPhase = ''
-    export PATH=$out/bin:$PATH
-    export HOME=$TMPDIR
-  '';
+  stestrFlags = [
+    "--test-path"
+    "stestr/tests"
+  ];
 }
