From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catt: 0.13.1 -> 0.13.2
Date: Fri, 04 Sep 2026 17:44:37 +0000
Message-ID: <559969.patch.d49bf9b3c7ad@nixpkgs.nixlore.dev>
In-Reply-To: <559969@nixpkgs.nixlore.dev>
References: <559969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559969/commits/d49bf9b3c7add8e8af83cbd81117ac5c07ceb707
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catt/package.nix | 36 +++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/catt/package.nix b/pkgs/by-name/ca/catt/package.nix
index 3cb3aa427faa..1f2078c3ca4c 100644
--- a/pkgs/by-name/ca/catt/package.nix
+++ b/pkgs/by-name/ca/catt/package.nix
@@ -1,16 +1,21 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
+  nix-update-script,
   python3Packages,
+  versionCheckHook,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "catt";
-  version = "0.13.1";
+  version = "0.13.2";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-hlCB06l4nzafvcnBNCXWiJsJNmP8n731bQgq5xvUZvM=";
+  src = fetchFromGitHub {
+    owner = "skorokithakis";
+    repo = "catt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VjwYfaBoQ7HMKG6BztAB3mmQps42MoHSAiC2jHbRS/Q=";
   };
 
   build-system = [
@@ -25,18 +30,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.yt-dlp
   ];
 
-  doCheck = false; # attempts to access various URLs
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require network access.
+    "test_stream_info_youtube_video"
+    "test_stream_info_youtube_playlist"
+    "test_stream_info_other_video"
+    "test_stream_info_direct_link"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   pythonImportsCheck = [
     "catt"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Send media from online sources to Chromecast devices";
+    description = "Allows you to send videos from many, many online sources to your Chromecast";
     homepage = "https://github.com/skorokithakis/catt";
     changelog = "https://github.com/skorokithakis/catt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.aaravrav ];
     mainProgram = "catt";
   };
 })
