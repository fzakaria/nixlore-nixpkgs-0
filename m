From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.declib: fix build with pycparser 3.12
Date: Wed, 02 Dec 2026 09:57:53 +0000
Message-ID: <596528.patch.761d8d47ac49@nixpkgs.nixlore.dev>
In-Reply-To: <596528@nixpkgs.nixlore.dev>
References: <596528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596528/commits/761d8d47ac4973e71b9697e8450adf4dead7f103
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/declib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/declib/default.nix b/pkgs/development/python-modules/declib/default.nix
index 377832c32b55..9db11ef4fe79 100644
--- a/pkgs/development/python-modules/declib/default.nix
+++ b/pkgs/development/python-modules/declib/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-u074QMyz9plYtRNSFGxFvzRsKiOxkfjQTh2sWVdP/II=";
   };
 
+  postPatch = ''
+    substituteInPlace declib/api/type_parser.py \
+      --replace-fail '_TokenStream(self.clex)' '_TokenStream(self.clex.token)'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
