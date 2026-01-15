From: =?utf-8?q?Thomas_Lang=C3=A9?= <thomas.lange.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rofimoji: Allow usage on Darwin platforms
Date: Thu, 15 Jan 2026 10:06:28 +0000
Message-ID: <480317.patch.f58abdd724c9@nixpkgs.nixlore.dev>
In-Reply-To: <480317@nixpkgs.nixlore.dev>
References: <480317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480317/commits/f58abdd724c98c6dc1acf65058618b593f1ef733
X-GitHub-Login: Lqp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support was introduced in Rofimoji 6.6.0
See: https://github.com/fdw/rofimoji/pull/224
And: https://github.com/fdw/rofimoji/releases/tag/6.6.0
---
 pkgs/by-name/ro/rofimoji/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
index aa7cca6eb539..e03e3e369cb1 100644
--- a/pkgs/by-name/ro/rofimoji/package.nix
+++ b/pkgs/by-name/ro/rofimoji/package.nix
@@ -3,9 +3,10 @@
   python3Packages,
   fetchFromGitHub,
   installShellFiles,
+  stdenv,
 
-  waylandSupport ? true,
-  x11Support ? true,
+  waylandSupport ? stdenv.isLinux,
+  x11Support ? stdenv.isLinux,
 
   wl-clipboard,
   wtype,
@@ -60,7 +61,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/fdw/rofimoji";
     changelog = "https://github.com/fdw/rofimoji/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ justinlovinger ];
   };
 }
