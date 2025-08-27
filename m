From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wlcs: 1.7.0 -> 1.8.1
Date: Wed, 27 Aug 2025 14:58:30 +0000
Message-ID: <437542.patch.776a05d88ab9@nixpkgs.nixlore.dev>
In-Reply-To: <437542@nixpkgs.nixlore.dev>
References: <437542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437542/commits/776a05d88ab936a455d8a43f209504e3dacece69
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for Mir 2.22.0
---
 pkgs/by-name/wl/wlcs/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wl/wlcs/package.nix b/pkgs/by-name/wl/wlcs/package.nix
index 6a81ca9b25e2..4420c05405d0 100644
--- a/pkgs/by-name/wl/wlcs/package.nix
+++ b/pkgs/by-name/wl/wlcs/package.nix
@@ -3,7 +3,6 @@
   lib,
   gitUpdater,
   fetchFromGitHub,
-  fetchpatch,
   testers,
   cmake,
   pkg-config,
@@ -15,24 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wlcs";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "MirServer";
     repo = "wlcs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BQPRymkbGu4YvTYXTaTMuyP5fHpqMWI4xPwjDRHZNEQ=";
+    hash = "sha256-W4/a7neFcaqdPIAWDk5TcIuIWZ76rC7xCk3beJVqE/E=";
   };
 
-  patches = [
-    # Remove when version > 1.7.0
-    (fetchpatch {
-      name = "0001-wlcs-Fix-GCC14-compat.patch";
-      url = "https://github.com/canonical/wlcs/commit/5c812e560052e2cbff4c6d26439935020ddee52f.patch";
-      hash = "sha256-8YrVKhgpTYZi8n4dZ4pRWJoAcZtr9eaFMv0NNV7/kWU=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
