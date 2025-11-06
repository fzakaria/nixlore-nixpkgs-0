From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mat2: fix tests
Date: Thu, 06 Nov 2025 15:37:29 +0000
Message-ID: <459178.patch.8df2b3b7aa08@nixpkgs.nixlore.dev>
In-Reply-To: <459178@nixpkgs.nixlore.dev>
References: <459178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459178/commits/8df2b3b7aa0843ab6ca96ce547e8404aa3d2e39f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7e92a1a28f20365a8a513d640e549940dc95fcf)
---
 pkgs/development/python-modules/mat2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 19ec148450c4..a934ff16b8bc 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -64,6 +64,11 @@ buildPythonPackage rec {
     ./executable-name.patch
     # hardcode path to mat2 executable
     ./tests.patch
+    (fetchpatch {
+      name = "fix-test_html.patch";
+      url = "https://github.com/jvoisin/mat2/commit/00b4f110711754496932c59d5af3c0b2ed694484.patch";
+      hash = "sha256-5h/nM1dK8HmYtoIBVGOvUegMFBpGxcfpn5O6QrjLi9M=";
+    })
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux) [
     (replaceVars ./bubblewrap-path.patch {
