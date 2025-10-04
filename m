From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hullcaster: 0.1.2 -> 0.2.0
Date: Sat, 04 Oct 2025 10:42:00 +0000
Message-ID: <448510.patch.0680da7c792f@nixpkgs.nixlore.dev>
In-Reply-To: <448510@nixpkgs.nixlore.dev>
References: <448510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448510/commits/0680da7c792fbf15ce060171009a6c8d95824216
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `hullcaster` to [`0.2.0`](https://github.com/gilcu3/hullcaster/releases/tag/v0.2.0).

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/by-name/hu/hullcaster/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
index 3a86468ff19f..7919a88a2630 100644
--- a/pkgs/by-name/hu/hullcaster/package.nix
+++ b/pkgs/by-name/hu/hullcaster/package.nix
@@ -1,21 +1,35 @@
 {
   lib,
+  alsa-lib,
+  dbus,
   fetchFromGitHub,
+  openssl,
+  pkg-config,
   rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "hullcaster";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "gilcu3";
     repo = "hullcaster";
     tag = "v${version}";
-    hash = "sha256-TaELX/xMxm7OTmVnvkgEmdhnVrIlxSNqlE73+I5qxCc=";
+    hash = "sha256-BR3klwy6vm6nJ38sgS/PGPQ19n0GJq6eQE97lHmg+kQ=";
   };
 
-  cargoHash = "sha256-jso9ofchUjpsck0qJN3rfFVM1Y6C8APmhwNzapU7Mug=";
+  cargoHash = "sha256-TZmRObtkwrHRy/I6hhacbHUWiajKDLnHafLWIwVM15o=";
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   # work around error: Could not create filepath: /homeless-shelter/.local/share
   checkFlags = [
