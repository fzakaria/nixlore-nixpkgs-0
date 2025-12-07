From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nps: set updateScript
Date: Sun, 07 Dec 2025 18:21:37 +0000
Message-ID: <468748.patch.bc9005d756ca@nixpkgs.nixlore.dev>
In-Reply-To: <468748@nixpkgs.nixlore.dev>
References: <468748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468748/commits/bc9005d756caf730d12c76c2a9d4fb5769d6c729
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
