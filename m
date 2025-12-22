From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: fix mail fetch failing with OpenSSL 3.6
Date: Mon, 22 Dec 2025 01:27:48 +0000
Message-ID: <473133.patch.9f8c66ceff00@nixpkgs.nixlore.dev>
In-Reply-To: <473133@nixpkgs.nixlore.dev>
References: <473133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473133/commits/9f8c66ceff00e7cd1920dbf7aac651f130ffb7f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 0e4e73f2d83e..a4562a1d0a7e 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  fetchpatch,
   applyPatches,
   bundlerEnv,
   callPackage,
@@ -28,6 +29,12 @@ let
     src = fetchFromGitHub (lib.importJSON ./source.json);
     patches = [
       ./fix-sendmail-location.diff
+      # Fix mail fetch failing with OpenSSL 3.6
+      # https://github.com/zammad/zammad/pull/5888
+      (fetchpatch {
+        url = "https://github.com/zammad/zammad/commit/01376d45f48df057e4377518e6f7e4a0db7de624.patch";
+        hash = "sha256-uH1/t0dP5nvh12GsJz6Yf/RXpf8+hkYoVJnLJAXqpuc=";
+      })
     ];
 
     postPatch = ''
