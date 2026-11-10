From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] google-fonts: add updateScript
Date: Tue, 10 Nov 2026 15:37:40 +0000
Message-ID: <586187.patch.d9be26f4249d@nixpkgs.nixlore.dev>
In-Reply-To: <586187@nixpkgs.nixlore.dev>
References: <586187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586187/commits/d9be26f4249de9386bc673e8218eb33374dcf8fd
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 4af5647cad58..ae64427c4082 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  nix-update-script,
   fonts ? [ ],
 }:
 
@@ -73,6 +74,13 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://fonts.google.com";
     description = "Font files available from Google Fonts";
