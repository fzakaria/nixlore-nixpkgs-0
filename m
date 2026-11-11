From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] surfpool: fix build with system zstd and sqlite
Date: Wed, 11 Nov 2026 13:05:06 +0000
Message-ID: <586704.patch.791da0245d1f@nixpkgs.nixlore.dev>
In-Reply-To: <586704@nixpkgs.nixlore.dev>
References: <586704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586704/commits/791da0245d1f174eb50b78e5ed0543e2315d623f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/su/surfpool/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 9a2795270b80..716385e52b18 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   versionCheckHook,
   openssl,
+  sqlite,
+  zstd,
 }:
 
 let
@@ -39,7 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+    zstd
+  ];
 
   doInstallCheck = true;
 
