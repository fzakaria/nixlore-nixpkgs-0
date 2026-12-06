From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix cross compilation
Date: Sun, 06 Dec 2026 19:02:01 +0000
Message-ID: <598417.patch.14aa61b3face@nixpkgs.nixlore.dev>
In-Reply-To: <598417@nixpkgs.nixlore.dev>
References: <598417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598417/commits/14aa61b3facec19c86acdda9d48eaa785468088a
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/virtualization/docker/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index e3cd0c253105..86ae4c8a1286 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -20,6 +20,7 @@ let
       initSupport ? false,
       # package dependencies
       stdenv,
+      buildPackages,
       fetchFromGitHub,
       buildGoModule,
       makeBinaryWrapper,
@@ -299,6 +300,8 @@ let
 
         vendorHash = null;
 
+        depsBuildBuild = lib.optionals withManPages [ buildPackages.stdenv.cc ];
+
         nativeBuildInputs = [
           makeBinaryWrapper
           pkg-config
@@ -336,7 +339,8 @@ let
           make dynbinary
         ''
         + lib.optionalString withManPages ''
-          make manpages
+          # The man page generator is compiled and run with `go run`
+          CC="$CC_FOR_BUILD" GOOS= GOARCH= make manpages
         ''
         + ''
           runHook postBuild
