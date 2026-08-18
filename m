From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pcffont: 0.0.25 -> 0.0.33
Date: Tue, 18 Aug 2026 11:25:04 +0000
Message-ID: <553882.patch.49f3caaecd68@nixpkgs.nixlore.dev>
In-Reply-To: <553882@nixpkgs.nixlore.dev>
References: <553882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553882/commits/49f3caaecd683bee1872d0a0148d65cfe5111689
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcffont/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
index f374126dde3f..ce304fb4dce8 100644
--- a/pkgs/development/python-modules/pcffont/default.nix
+++ b/pkgs/development/python-modules/pcffont/default.nix
@@ -6,25 +6,28 @@
   nix-update-script,
   uv-build,
   bdffont,
+  freetype-py,
 }:
 
 buildPythonPackage rec {
   pname = "pcffont";
-  version = "0.0.25";
+  version = "0.0.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TakWolf";
     repo = "pcffont";
     tag = version;
-    hash = "sha256-xxTOw7Fdey5YKDY1kq3EiAjW2jNHIU3wFDKvHdPgAQc=";
+    hash = "sha256-inK/+oQkWfhIwhUjN3TkKvyk0AAxoliSsUzR84tLt9U=";
   };
 
   build-system = [ uv-build ];
 
-  dependencies = [ bdffont ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    bdffont
+    freetype-py
+  ];
 
   pythonImportsCheck = [ "pcffont" ];
 
