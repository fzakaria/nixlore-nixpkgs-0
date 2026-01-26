From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycdio: disables tests that have problems with python 3.13 (#482857)
Date: Mon, 26 Jan 2026 09:58:30 +0000
Message-ID: <483931.patch.f66647830db3@nixpkgs.nixlore.dev>
In-Reply-To: <483931@nixpkgs.nixlore.dev>
References: <483931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483931/commits/f66647830db352eaefc15ad4235406618e5e4726
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index 3217824701b8..e851ba916076 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -43,6 +43,14 @@ buildPythonPackage (finalAttrs: {
 
   enabledTestPaths = [ "test/test-*.py" ];
 
+  disabledTests = [
+    # Test are depending on image files that are not there
+    "test_fs"
+    "test_bincue"
+    "test_read"
+    "test_cdda"
+  ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
   };
