From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.htmldate: fix tests with dateparser 1.4.2
Date: Tue, 04 Aug 2026 22:46:29 +0000
Message-ID: <549328.patch.af46b891fdb2@nixpkgs.nixlore.dev>
In-Reply-To: <549328@nixpkgs.nixlore.dev>
References: <549328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549328/commits/af46b891fdb2283e93639ddfc57f859731e85567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmldate/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
index adb22cd753b2..805efeb1cd04 100644
--- a/pkgs/development/python-modules/htmldate/default.nix
+++ b/pkgs/development/python-modules/htmldate/default.nix
@@ -5,6 +5,7 @@
   dateparser,
   faust-cchardet,
   fetchFromGitHub,
+  fetchpatch,
   lxml,
   pytestCheckHook,
   python-dateutil,
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-3qtksgzqcgWtUv81Aqeh0nTWYnH0PjPLG4NuYChbV0g=";
   };
 
+  patches = [
+    # https://github.com/adbar/htmldate/pull/199
+    (fetchpatch {
+      name = "fix-tests-with-dateparser-1.4.2.patch";
+      url = "https://github.com/adbar/htmldate/commit/14c70c4944f1a6950bedaf8b6e46b6ec726984b8.patch";
+      hash = "sha256-rtRUk9lGsNQyOZ5RAjvMP5JRa4WGWdo0Xzh0OvskYPs=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
