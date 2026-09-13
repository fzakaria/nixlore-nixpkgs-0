From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] dart-source: enable strictDeps, enable structuredAttrs
Date: Sun, 13 Sep 2026 16:10:24 +0000
Message-ID: <562933.patch.e85db6edf8c2@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/e85db6edf8c2368673bd6feb5efd3b4a46e6df14
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index fe1cbb1acd83..d5381d48abc7 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -62,6 +62,8 @@ let
       writableTmpDirAsHomeHook
     ];
 
+    strictDeps = true;
+
     env = {
       NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
       GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
@@ -117,6 +119,8 @@ let
       find . -name "*.pyc" -delete
       cp --recursive sdk $out
     '';
+
+    __structuredAttrs = true;
   });
 in
 dart-bin.overrideAttrs (oldAttrs: {
