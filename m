From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mediafile: disable test failing with mutagen 1.48
Date: Sun, 09 Aug 2026 16:34:17 +0000
Message-ID: <550845.patch.56aa4d41b398@nixpkgs.nixlore.dev>
In-Reply-To: <550845@nixpkgs.nixlore.dev>
References: <550845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550845/commits/56aa4d41b39894064a5758005fbc4d6845fddf6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediafile/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
index 411ed9edd046..a2eaa3adc66d 100644
--- a/pkgs/development/python-modules/mediafile/default.nix
+++ b/pkgs/development/python-modules/mediafile/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # https://github.com/beetbox/mediafile/issues/109
+    "test/test_mediafile.py::OpusTest::test_read_audio_properties"
+  ];
+
   pythonImportsCheck = [ "mediafile" ];
 
   meta = {
