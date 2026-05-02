From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harlequin: pin textual to 8.2.4
Date: Sat, 02 May 2026 20:20:26 +0000
Message-ID: <515957.patch.ccc5d502f028@nixpkgs.nixlore.dev>
In-Reply-To: <515957@nixpkgs.nixlore.dev>
References: <515957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515957/commits/ccc5d502f028ac26b83e81f45ef7e0dab92afe7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index e344a1a891c4..26246b46aa86 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python3Packages,
+  python3,
   fetchFromGitHub,
   nix-update-script,
   glibcLocales,
@@ -10,6 +10,23 @@
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
 }:
+
+let
+  python = python3.override {
+    packageOverrides = _final: prev: {
+      # throws a runtime error with textual 8.2.5:
+      # KeyError: 'textual-ansi'
+      textual = prev.textual.overridePythonAttrs (old: rec {
+        version = "8.2.4";
+        src = old.src.override {
+          tag = "v${version}";
+          hash = "sha256-827cm9pcj1o1FYeaoWKCJ6dEyXeDop4kYd205cySTfg=";
+        };
+      });
+    };
+  };
+  python3Packages = python.pkgs;
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
   version = "2.5.2";
