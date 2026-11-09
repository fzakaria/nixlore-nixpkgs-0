From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speechrecognition: disable test_openai
Date: Mon, 09 Nov 2026 00:28:34 +0000
Message-ID: <585193.patch.3f1a26c9fac6@nixpkgs.nixlore.dev>
In-Reply-To: <585193@nixpkgs.nixlore.dev>
References: <585193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585193/commits/3f1a26c9fac6460012833e76d84b22150c11cd56
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/speechrecognition/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index aa6fb8e0a8c7..ff495a3cddff 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -109,6 +109,10 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # vosk is not available in nixpkgs
     "tests/recognizers/test_vosk.py"
+
+    # openai 3.x uses httpx2, which respx cannot intercept; these tests
+    # attempt a real network call and fail with openai.APIConnectionError.
+    "tests/recognizers/whisper_api/test_openai.py"
   ];
 
   __darwinAllowLocalNetworking = true;
