From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentype-feature-freezer: fix eval error in updateScript
Date: Wed, 15 Oct 2025 00:11:19 +0000
Message-ID: <452109.patch.f5e18aa70784@nixpkgs.nixlore.dev>
In-Reply-To: <452109@nixpkgs.nixlore.dev>
References: <452109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452109/commits/f5e18aa70784394e08c2536fd26a8811a1c75f0a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: dc3478c0f3902342380a8772b6ab061f4a600ac6
---
 .../python-modules/opentype-feature-freezer/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
index d80b6b3cc79a..4b5a23a0052b 100644
--- a/pkgs/development/python-modules/opentype-feature-freezer/default.nix
+++ b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     "test_warn_substituting_glyphs_without_unicode"
   ];
 
-  passthru.updateScript = gitUpdater { rev = "v"; };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Permanently \"apply\" OpenType features to fonts, by remapping their Unicode assignments";
