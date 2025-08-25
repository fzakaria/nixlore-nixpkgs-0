From: "Sven Over" <sven@svenover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spr 1.3.4 -> 1.3.7
Date: Mon, 25 Aug 2025 13:39:10 +0000
Message-ID: <436786.patch.ba68d96c62ce@nixpkgs.nixlore.dev>
In-Reply-To: <436786@nixpkgs.nixlore.dev>
References: <436786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436786/commits/ba68d96c62ceeaf274063e606b488c8709314644
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spr/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spr/package.nix b/pkgs/by-name/sp/spr/package.nix
index f5dfe9252be8..9d32e9c54e48 100644
--- a/pkgs/by-name/sp/spr/package.nix
+++ b/pkgs/by-name/sp/spr/package.nix
@@ -1,19 +1,25 @@
 {
+  fetchCrate,
   lib,
+  openssl,
+  pkg-config,
   rustPlatform,
-  fetchCrate,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "spr";
-  version = "1.3.4";
+  version = "1.3.7";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-lsdWInJWcofwU3P4vAWcLQeZuV3Xn1z30B7mhODJ4Vc=";
+    hash = "sha256-YmmPxsDoV1sYmqY0Jfqm3xTPmu7WWuIUQyOaICu3stM=";
   };
 
-  cargoHash = "sha256-4fYQM+GQ5yqES8HQ23ft4wfM5mwDdcWuE5Ed2LST9Gw=";
+  cargoHash = "sha256-cQsxRrs/pBe/xmqpp5vi1VRJo8jCAufYJrMigxs/tWY=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
 
   meta = with lib; {
     description = "Submit pull requests for individual, amendable, rebaseable commits to GitHub";
