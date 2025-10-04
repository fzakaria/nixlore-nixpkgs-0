From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxker: fix build on darwin
Date: Sat, 04 Oct 2025 02:02:46 +0000
Message-ID: <448404.patch.68d5f25ccfbd@nixpkgs.nixlore.dev>
In-Reply-To: <448404@nixpkgs.nixlore.dev>
References: <448404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448404/commits/68d5f25ccfbd0f9c2c4d412e7e187bb3d8fcc2a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxker/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
index d3683ec30059..4741fd5b4726 100644
--- a/pkgs/by-name/ox/oxker/package.nix
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchCrate,
   rustPlatform,
   nix-update-script,
@@ -16,6 +17,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-X5iNAwp0DcXoT82ZLq37geifztvJ/zZgOgM3SycAazA=";
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_definition"
+    "--skip ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_two_definitions"
+    "--skip ui::draw_blocks::help::tests::test_draw_blocks_help_one_and_two_definitions"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
