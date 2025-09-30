From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] python3Packages.torchvision: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:29 +0000
Message-ID: <447364.patch.28f33de7dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/28f33de7dd9e92a21cc754b0187b1375d4edb209
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchvision/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index bec58361183e..50997ca76193 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   torch,
-  apple-sdk_13,
   buildPythonPackage,
   darwinMinVersionHook,
   fetchFromGitHub,
@@ -55,14 +54,6 @@ buildPythonPackage {
     libjpeg_turbo
     libpng
     torch.cxxdev
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # This should match the SDK used by `torch` above
-    apple-sdk_13
-
-    # error: unknown type name 'MPSGraphCompilationDescriptor'; did you mean 'MPSGraphExecutionDescriptor'?
-    # https://developer.apple.com/documentation/metalperformanceshadersgraph/mpsgraphcompilationdescriptor/
-    (darwinMinVersionHook "12.0")
   ];
 
   dependencies = [
