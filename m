From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl: Fix build on powerpc-linux
Date: Thu, 03 Dec 2026 04:05:08 +0000
Message-ID: <596907.patch.3b62163e80e7@nixpkgs.nixlore.dev>
In-Reply-To: <596907@nixpkgs.nixlore.dev>
References: <596907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596907/commits/3b62163e80e70479621a2025f85783a96dceef6d
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 2fde88e10b5f..d4167db076dc 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -60,7 +60,15 @@ let
         rm configure
       '';
 
-      patches = [ ./nix-ssl-cert-file.patch ] ++ patches;
+      patches = [
+        ./nix-ssl-cert-file.patch
+      ]
+      ++ lib.optional (stdenv.hostPlatform.isPower || stdenv.hostPlatform.isPower64) (fetchpatch2 {
+        name = "fix-ppc32-libressl-build.patch";
+        url = "https://github.com/libressl/portable/commit/b110e6f77ed91e496d8ddd301bfd43c33950ee6f.patch?full_index=1";
+        hash = "sha256-/0fbLWVVR94VNyQ2ts67Ds0DlkJpP/SBbg3AoBTtPY0=";
+      })
+      ++ patches;
 
       postPatch = ''
         patchShebangs tests/
