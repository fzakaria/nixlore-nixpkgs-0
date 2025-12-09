From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nps: set updateScript
Date: Tue, 09 Dec 2025 16:11:50 +0000
Message-ID: <469328.patch.914abfbca450@nixpkgs.nixlore.dev>
In-Reply-To: <469328@nixpkgs.nixlore.dev>
References: <469328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469328/commits/914abfbca45049b1bec213723e4bd2952c13bfb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc9005d756caf730d12c76c2a9d4fb5769d6c729)
---
 pkgs/by-name/np/nps/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
index 60d1a09a52fd..a2dda54bc07c 100644
--- a/pkgs/by-name/np/nps/package.nix
+++ b/pkgs/by-name/np/nps/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   nix,
+  nix-update-script,
   fetchFromGitHub,
   rustPlatform,
 }:
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeCheckInputs = [ nix ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cache the nix package list, query and sort results by relevance";
     longDescription = ''
