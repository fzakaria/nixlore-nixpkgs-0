From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.albumentationsx: disable telemetry by default
Date: Mon, 27 Jul 2026 03:39:08 +0000
Message-ID: <546159.patch.19b9ea6e7c53@nixpkgs.nixlore.dev>
In-Reply-To: <546159@nixpkgs.nixlore.dev>
References: <546159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546159/commits/19b9ea6e7c531a31baf9591b6de2b524e0e7664e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/albumentationsx/default.nix            | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/albumentationsx/default.nix b/pkgs/development/python-modules/albumentationsx/default.nix
index 2689048ec00d..9f0390968f30 100644
--- a/pkgs/development/python-modules/albumentationsx/default.nix
+++ b/pkgs/development/python-modules/albumentationsx/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-exCQwduQM29K5Omb48KYIqm2D4yfOKFFEr37zhIvACY=";
   };
 
+  postPatch = ''
+    substituteInPlace albumentations/core/analytics/settings.py \
+      --replace-fail '"telemetry": True,' '"telemetry": False,'
+  '';
+
   build-system = [
     hatchling
   ];
@@ -121,6 +126,9 @@ buildPythonPackage (finalAttrs: {
 
     # Requires unfree google-docstring-parser
     "tests/test_docstrings.py"
+
+    # Fails due to disabling telemetry in postPatch
+    "tests/test_telemetry.py"
   ];
 
   meta = {
