From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lowfi: 1.7.2 -> 2.0.0
Date: Sun, 04 Jan 2026 20:47:21 +0000
Message-ID: <476944.patch.655b897723d5@nixpkgs.nixlore.dev>
In-Reply-To: <476944@nixpkgs.nixlore.dev>
References: <476944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476944/commits/655b897723d5723af71ba62a78b0b2f2ccb6525a
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/talwat/lowfi/releases/tag/2.0.0
Diff: https://github.com/talwat/lowfi/compare/1.7.2...2.0.0
---
 pkgs/by-name/lo/lowfi/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
index 2d6f4bc2e6b0..31719da8169d 100644
--- a/pkgs/by-name/lo/lowfi/package.nix
+++ b/pkgs/by-name/lo/lowfi/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lowfi";
-  version = "1.7.2";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "talwat";
     repo = "lowfi";
     tag = version;
-    hash = "sha256-0Oim1nGll76APjjfNCuJgjOlEJxAU6vZteECEFhsWkI=";
+    hash = "sha256-TxERRLfXKtbtKiIOlwVJKXiAdQ4EvzgzdIrXoBYPPCg=";
   };
 
-  cargoHash = "sha256-vInuM96TJuewhFafDkhOiZiyxwc6SeBsSH8Fs8YIRRs=";
+  cargoHash = "sha256-9WYvzfCA7e+lN1P3/RhClxrHEA+/PIHggXUg4mjTY54=";
 
   buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "mpris" ];
 
@@ -35,6 +35,11 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
   ];
 
+  checkFlags = [
+    # Skip this test as it doesn't work in the nix sandbox
+    "--skip=tests::tracks::list::download"
+  ];
+
   meta = {
     description = "Extremely simple lofi player";
     homepage = "https://github.com/talwat/lowfi";
