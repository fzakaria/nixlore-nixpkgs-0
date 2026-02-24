From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.compressed-tensors: disable on python 3.14 due to torch issue
Date: Tue, 24 Feb 2026 20:33:55 +0000
Message-ID: <493778.patch.28ea32e9aad5@nixpkgs.nixlore.dev>
In-Reply-To: <493778@nixpkgs.nixlore.dev>
References: <493778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493778/commits/28ea32e9aad5468fc73ac8c82a26a7af951a0834
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compressed-tensors/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index b3b460f04aac..0d61a54860f3 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -35,6 +36,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XsQRP186ISarMMES3P+ov4t/1KKJdl0tXBrfpjyM3XA=";
   };
 
+  #  RuntimeError("torch.compile is not supported on Python 3.14+")
+  disabled = pythonAtLeast "3.14";
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools_scm==8.2.0" "setuptools_scm"
