From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scipy: fix build failure
Date: Wed, 05 Aug 2026 11:16:16 +0000
Message-ID: <549494.patch.846f0d725736@nixpkgs.nixlore.dev>
In-Reply-To: <549494@nixpkgs.nixlore.dev>
References: <549494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549494/commits/846f0d7257362b7b691189415d8747e5371317e4
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 388e665f78cc..967f0f49c7a4 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -134,6 +134,11 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (python.isPy311) [
     # https://github.com/scipy/scipy/issues/22789 Observed only with Python 3.11
     "test_funcs"
+  ]
+  ++ lib.optionals (python.isPy312) [
+    # failure caused by the inconsistent RNG implementation across python versions
+    # https://github.com/NixOS/nixpkgs/issues/547063
+    "test_support_moments_sample"
   ];
 
   doCheck = !(stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin);
