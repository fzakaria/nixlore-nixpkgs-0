From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] picard: put pytestCheckHook in nativeCheckInputs
Date: Sat, 02 May 2026 18:36:12 +0000
Message-ID: <515936.patch.aa3f97bb8de8@nixpkgs.nixlore.dev>
In-Reply-To: <515936@nixpkgs.nixlore.dev>
References: <515936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515936/commits/aa3f97bb8de8c01c941e09b630b253866d563b9b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 625ede2d9228..78f406dc7cf4 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -31,7 +31,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     gettext
     qt5.wrapQtAppsHook
-    pythonPackages.pytestCheckHook
   ]
   ++ lib.optionals (pyqt5.multimediaEnabled) [
     gst_all_1.gst-libav
@@ -67,6 +66,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "--localedir=${placeholder "out"}/share/locale"
   ];
 
+  nativeCheckInputs = [
+    pythonPackages.pytestCheckHook
+  ];
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
