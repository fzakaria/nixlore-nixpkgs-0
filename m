From: "adam" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lowfi: enable the scrape feature
Date: Mon, 17 Nov 2025 10:33:48 +0000
Message-ID: <462541.patch.b8f82b0c86ad@nixpkgs.nixlore.dev>
In-Reply-To: <462541@nixpkgs.nixlore.dev>
References: <462541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462541/commits/b8f82b0c86ad6b07ee0a0f78e3feb4df74828493
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a new scraping feature that should be enabled by default
#446140 missed this
---
 pkgs/by-name/lo/lowfi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
index 2d6f4bc2e6b0..aeeb32343fb1 100644
--- a/pkgs/by-name/lo/lowfi/package.nix
+++ b/pkgs/by-name/lo/lowfi/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-vInuM96TJuewhFafDkhOiZiyxwc6SeBsSH8Fs8YIRRs=";
 
-  buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "mpris" ];
+  buildFeatures = [ "scrape" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "mpris" ];
 
   nativeBuildInputs = [
     pkg-config
