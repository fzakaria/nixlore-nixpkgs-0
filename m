From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] duckdb: add versionCheckHook
Date: Thu, 01 Jan 2026 16:09:51 +0000
Message-ID: <475940.patch.cab8faf24131@nixpkgs.nixlore.dev>
In-Reply-To: <475940@nixpkgs.nixlore.dev>
References: <475940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475940/commits/cab8faf241319ef4d4a874da6bfe01b2306e0513
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15f9e59be45d19509e65fd938d28365541ff2744)
---
 pkgs/by-name/du/duckdb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index c290d632a57d..2319a5576467 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -10,6 +10,7 @@
   unixODBC,
   withJdbc ? false,
   withOdbc ? false,
+  versionCheckHook,
 }:
 
 let
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   installCheckPhase =
     let
       excludes = map (pattern: "exclude:'${pattern}'") (
