From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sieve-editor-gui: set updateScript
Date: Mon, 02 Nov 2026 14:14:48 +0000
Message-ID: <582246.patch.cd0180b6c2d1@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246/commits/cd0180b6c2d1b0964fb5af2bb185932a5da5ab64
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sieve-editor-gui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index 248ffd1f2968..77b877184cde 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -9,6 +9,7 @@
   copyDesktopItems,
   runCommand,
   zip,
+  nix-update-script,
 }:
 
 let
@@ -95,6 +96,10 @@ buildNpmPackage {
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Activate, edit, delete and add Sieve scripts with a convenient interface";
     homepage = "https://github.com/thsmi/sieve";
