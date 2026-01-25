From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rzpipe: patch rizin location
Date: Sun, 25 Jan 2026 17:47:22 +0000
Message-ID: <483704.patch.b1c8645f2581@nixpkgs.nixlore.dev>
In-Reply-To: <483704@nixpkgs.nixlore.dev>
References: <483704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483704/commits/b1c8645f258141318b461dd977ae083872c06f7b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rzpipe/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index e970f86befb3..81fc76c8bec2 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  rizin,
 }:
 
 buildPythonPackage rec {
@@ -15,6 +16,11 @@ buildPythonPackage rec {
     hash = "sha256-KKqPFMGgsmiYZ0tXTIhhvhLDfm/iV8JcYeVc4akezYc=";
   };
 
+  postPatch = ''
+    substituteInPlace rzpipe/open_sync.py \
+      --replace-fail "cmd = [rze," "cmd = ['${lib.getExe rizin}',"
+  '';
+
   build-system = [ setuptools ];
 
   # No native rz_core library
