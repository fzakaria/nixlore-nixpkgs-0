From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] paperless-ngx: add nix-update-script
Date: Thu, 07 May 2026 00:03:45 +0000
Message-ID: <517478.patch.1d685903ed83@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478/commits/1d685903ed83c0bcf6c0fa005b0535d6da6b4923
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 71831a1831de..40d428dcabf3 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -27,6 +27,7 @@
   symlinkJoin,
   nltk-data,
   lndir,
+  nix-update-script,
   pythonPackageOverrides ? null,
 }:
 let
@@ -365,6 +366,12 @@ python.pkgs.buildPythonApplication (
         tesseract5
         ;
       tests = { inherit (nixosTests) paperless; };
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "frontend"
+        ];
+      };
     };
 
     meta = {
