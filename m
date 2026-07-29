From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312.scipy: Fix build failure
Date: Wed, 29 Jul 2026 14:09:08 +0000
Message-ID: <547098.patch.727c76090d4b@nixpkgs.nixlore.dev>
In-Reply-To: <547098@nixpkgs.nixlore.dev>
References: <547098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547098/commits/727c76090d4b5802c194553c31493f867357823c
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 388e665f78cc..5ea8f37cba65 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -134,6 +134,11 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (python.isPy311) [
     # https://github.com/scipy/scipy/issues/22789 Observed only with Python 3.11
     "test_funcs"
+  ] ++ lib.optionals (python.isPy312) [
+    # occasional failure caused by the non-deterministic (across python version
+    # and implementation detail) RNG
+    # https://github.com/NixOS/nixpkgs/issues/547063
+    "test_support_moments_sample"
   ];
 
   doCheck = !(stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin);
