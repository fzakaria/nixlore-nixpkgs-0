From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: backport upstream fix to fix build failure with cuda enabled
Date: Wed, 23 Sep 2026 19:51:47 +0000
Message-ID: <566302.patch.7eac34eee027@nixpkgs.nixlore.dev>
In-Reply-To: <566302@nixpkgs.nixlore.dev>
References: <566302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566302/commits/7eac34eee027399b59ea13473f06ae4b353255ea
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 63dc9ac1edb6..ee12783bfa63 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -306,6 +306,16 @@ effectiveStdenv.mkDerivation {
     [
       ./cuda_opt_flow.patch
     ]
+    ++ optionals (lib.versionOlder version "4.14.0") [
+      # Backport https://github.com/opencv/opencv_contrib/pull/4130
+      (fetchpatch {
+        name = "videostab-add-missing-include-to-fix-build-failure";
+        url = "https://github.com/opencv/opencv_contrib/commit/054007b78c8288ef2fd040e77dc0cf2e45f70c15.patch";
+        stripLen = 2;
+        extraPrefix = "opencv_contrib/";
+        hash = "sha256-vDW6kfDmwPB/tTurkDXuvViXrzXYV4njjDN6kLoIvJ4=";
+      })
+    ]
     ++ optionals (cudaPackages.cudaAtLeast "13.2") [
       # Backport https://github.com/opencv/opencv_contrib/pull/4097
       (fetchpatch {
