From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_exporter: 1.4.0 -> 1.4.1
Date: Tue, 11 Aug 2026 12:47:03 +0000
Message-ID: <551480.patch.ce3b2e128dcc@nixpkgs.nixlore.dev>
In-Reply-To: <551480@nixpkgs.nixlore.dev>
References: <551480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551480/commits/ce3b2e128dcca911d332e4df8bf0db66156e1bb4
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pg_exporter/package.nix b/pkgs/by-name/pg/pg_exporter/package.nix
index 87ec8e64f0c4..acd9cc746343 100644
--- a/pkgs/by-name/pg/pg_exporter/package.nix
+++ b/pkgs/by-name/pg/pg_exporter/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -8,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pg_exporter";
-  version = "1.4.0";
+  version = "1.4.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "pg_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HDXs4yUeFmdITQATIxg6uRXHlgmA6yy1hA9Zasvk/zs=";
+    hash = "sha256-ZQWbDpKv7H2VMu49dsYmEoFYun3oHPccwFr4L4JoLYA=";
   };
 
   vendorHash = "sha256-XYgRwYKar/sqMCSnJ865FsM55mCVanbXrZ6aTf6Ksvc=";
@@ -24,6 +23,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
