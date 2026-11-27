From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton.gpuCheck: fix build
Date: Fri, 27 Nov 2026 16:29:00 +0000
Message-ID: <594253.patch.57c4cfe00247@nixpkgs.nixlore.dev>
In-Reply-To: <594253@nixpkgs.nixlore.dev>
References: <594253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594253/commits/57c4cfe00247c5ed0f097626a9d6f6538a931205
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/triton/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index b01072c8e220..70b22145bebd 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -269,6 +269,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
       nativeBuildInputs = [
         (python.withPackages (ps: [
+          ps.cloudpickle
           ps.expecttest
           ps.scipy
           ps.torchWithCuda
@@ -353,6 +354,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         "python/test/unit/language/test_core.py::test_scaled_dot[64-128-128-True-False-True-e4m3-fp16-4-16-1]"
       ];
 
+      # import path conflict
+      preCheck = ''
+        rm -r python/triton
+      '';
+
       enabledTestPaths = [
         "python/test/unit"
       ];
