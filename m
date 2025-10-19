From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: refactor to make update script work
Date: Sun, 19 Oct 2025 08:54:14 +0000
Message-ID: <453468.patch.d226448a6278@nixpkgs.nixlore.dev>
In-Reply-To: <453468@nixpkgs.nixlore.dev>
References: <453468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453468/commits/d226448a6278de9d5bb7c41a953cb7073f063933
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index f319fd0e1345..78e6c0a975bf 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -8,26 +8,20 @@
   perl,
   pkg-config,
   vpnc-scripts,
-  fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "gpclient";
-  version = "2.4.1";
 
-  src = fetchFromGitHub {
-    owner = "yuezk";
-    repo = "GlobalProtect-openconnect";
-    rev = "v${version}";
-    hash = "sha256-MY4JvftrC6sR8M0dFvnGZOkvHIhPRcyct9AG/8527gw=";
-  };
-
-  inherit (gpauth) meta;
+  inherit (gpauth)
+    src
+    version
+    cargoHash
+    meta
+    ;
 
   buildAndTestSubdir = "apps/gpclient";
 
-  cargoHash = "sha256-8LSGuRnWRWeaY6t25GdZ2y4hGIJ+mP3UBXRjcvPuD6U=";
-
   nativeBuildInputs = [
     perl
     makeWrapper
