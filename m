From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro: fix build with system libgit2
Date: Tue, 10 Nov 2026 20:10:44 +0000
Message-ID: <586356.patch.3375402a9ad9@nixpkgs.nixlore.dev>
In-Reply-To: <586356@nixpkgs.nixlore.dev>
References: <586356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586356/commits/3375402a9ad91fa7e151c2d22de3aa6fc984d51e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comodoro/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 9e946a35593c..8487d0414d2d 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -8,6 +8,7 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
+  libgit2,
   pkg-config,
   rustPlatform,
   stdenv,
@@ -62,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # dbus is provided by vendors on windows
-  buildInputs = lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+  buildInputs = [ libgit2 ] ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
 
   buildFeatures =
     buildFeatures'
