From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycdio: fix test for fs,read
Date: Mon, 26 Jan 2026 09:58:31 +0000
Message-ID: <483931.patch.0e66ce803b28@nixpkgs.nixlore.dev>
In-Reply-To: <483931@nixpkgs.nixlore.dev>
References: <483931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483931/commits/0e66ce803b28d14c1e09b482f655e2876f0ce187
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index e851ba916076..4449da9a848d 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -39,15 +39,18 @@ buildPythonPackage (finalAttrs: {
     libiconv
   ];
 
+  postPatch = ''
+    substituteInPlace {data,test}/isofs-m1.cue \
+      --replace-fail "ISOFS-M1.BIN" "isofs-m1.bin"
+  '';
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   enabledTestPaths = [ "test/test-*.py" ];
 
   disabledTests = [
     # Test are depending on image files that are not there
-    "test_fs"
     "test_bincue"
-    "test_read"
     "test_cdda"
   ];
 
