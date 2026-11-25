From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotatui: 0.48.0 -> 0.49.0, enable __structuredAttrs and strictDeps
Date: Wed, 25 Nov 2026 13:14:40 +0000
Message-ID: <593058.patch.644eee134cf8@nixpkgs.nixlore.dev>
In-Reply-To: <593058@nixpkgs.nixlore.dev>
References: <593058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593058/commits/644eee134cf88bfde17827a7637f7be63d398fb6
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotatui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
index 55dbef14d74c..a928e274ecf8 100644
--- a/pkgs/by-name/sp/spotatui/package.nix
+++ b/pkgs/by-name/sp/spotatui/package.nix
@@ -14,16 +14,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotatui";
-  version = "0.48.0";
+  version = "0.49.0";
 
   src = fetchFromGitHub {
     owner = "LargeModGames";
     repo = "spotatui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sKR5fqExcLJ/QkYwMmYjuLVJZS9yJRDtpNIyBxubSDE=";
+    hash = "sha256-9E16LTkV4i1ltmyJHd4mWpGaqNVS0fNDnzW7dEWeCj4=";
   };
 
-  cargoHash = "sha256-rLvDD6Sa9lXWd4jLh26veCHsn5ooGG/McZ0jN3Aa2aw=";
+  cargoHash = "sha256-9piwsgn1w2VPkW3MxzQIS1k3OI8yrpvYSMozgA7xLAk=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional withPipewireVisualizer rustPlatform.bindgenHook;
 
@@ -54,6 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Fully standalone Spotify client for the terminal";
     homepage = "https://github.com/LargeModGames/spotatui";
