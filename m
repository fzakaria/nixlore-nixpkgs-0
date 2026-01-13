From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] usbrip: modernize
Date: Tue, 13 Jan 2026 13:29:36 +0000
Message-ID: <479685.patch.8dd4a09fffa1@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/8dd4a09fffa19da485303be91db4f25e811efd46
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbrip/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/us/usbrip/package.nix b/pkgs/by-name/us/usbrip/package.nix
index 11e25d1053b6..f7629d99a9ec 100644
--- a/pkgs/by-name/us/usbrip/package.nix
+++ b/pkgs/by-name/us/usbrip/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "usbrip";
   version = "0-unstable-2021-07-02";
   pyproject = true;
@@ -13,9 +13,16 @@ python3.pkgs.buildPythonApplication {
     owner = "snovvcrash";
     repo = "usbrip";
     rev = "0f3701607ba13212ebefb4bbd9e68ec0e22d76ac";
-    sha256 = "1vws8ybhv7szpqvlbmv0hrkys2fhhaa5bj9dywv3q2y1xmljl0py";
+    hash = "sha256-/gIqae3BCzw29y3JVZSC0AntZ4Zg10U3vl+fDZdHmu8=";
   };
 
+  postPatch = ''
+    # Remove install helpers which we don't need
+    substituteInPlace setup.py \
+      --replace-fail "resolve('wheel')" "" \
+      --replace-fail "'install': LocalInstallCommand," ""
+  '';
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
@@ -24,13 +31,6 @@ python3.pkgs.buildPythonApplication {
     tqdm
   ];
 
-  postPatch = ''
-    # Remove install helpers which we don't need
-    substituteInPlace setup.py \
-      --replace-fail "resolve('wheel')" "" \
-      --replace-fail "'install': LocalInstallCommand," ""
-  '';
-
   # Project has no tests
   doCheck = false;
 
@@ -38,10 +38,10 @@ python3.pkgs.buildPythonApplication {
 
   meta = {
     description = "Tool to track the history of USB events";
-    mainProgram = "usbrip";
     homepage = "https://github.com/snovvcrash/usbrip";
-    license = with lib.licenses; [ gpl3Plus ];
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "usbrip";
     platforms = lib.platforms.linux;
   };
-}
+})
