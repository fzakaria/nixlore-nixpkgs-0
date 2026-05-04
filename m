From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primer3: fix build
Date: Mon, 04 May 2026 09:27:28 +0000
Message-ID: <516399.patch.0295540e2f3d@nixpkgs.nixlore.dev>
In-Reply-To: <516399@nixpkgs.nixlore.dev>
References: <516399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516399/commits/0295540e2f3df6ac039d9164537b2959808ea795
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/327112476
---
 pkgs/development/python-modules/primer3/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/primer3/default.nix b/pkgs/development/python-modules/primer3/default.nix
index 5076c40c3e77..6fd5dcf066fb 100644
--- a/pkgs/development/python-modules/primer3/default.nix
+++ b/pkgs/development/python-modules/primer3/default.nix
@@ -23,12 +23,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-HL/kFpz5xvFDKgef2+AI/qjs2jakl00qfPSABYMGyrI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "Cython~=3.1.0" "cython"
+  '';
+
   build-system = [
+    cython
     distutils
     setuptools
   ];
 
-  nativeBuildInputs = [ cython ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
 
   nativeCheckInputs = [
     click
