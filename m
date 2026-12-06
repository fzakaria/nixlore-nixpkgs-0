From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] libosmocore: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:53 +0000
Message-ID: <598343.patch.ed07b4f5766e@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/ed07b4f5766ecd2d6d4426e307574362552ccde0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmocore/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libosmocore/package.nix b/pkgs/by-name/li/libosmocore/package.nix
index 672a5a686a01..27de4fa68da6 100644
--- a/pkgs/by-name/li/libosmocore/package.nix
+++ b/pkgs/by-name/li/libosmocore/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  bashNonInteractive,
   fetchFromGitHub,
   gnutls,
   libmnl,
@@ -34,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     libmnl
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -41,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of osmo-release.sh
     gnutls
     liburing
     libusb1
