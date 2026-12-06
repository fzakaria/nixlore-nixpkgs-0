From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] haskellPackages.retroclash-sim: fix linking on darwin
Date: Sun, 06 Dec 2026 17:00:17 +0000
Message-ID: <598371.patch.5a41d3990789@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/5a41d3990789e4db7b087b82a5cbada0796344f7
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..eba26b26f2db 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -46,6 +46,9 @@ self: super:
     # issues finding libcharset.h without libiconv in buildInputs on darwin.
     with-utf8 = addExtraLibrary pkgs.libiconv super.with-utf8;
 
+    # sdl2's pkg-config flags on darwin add -lSDL2main, which isn't found without SDL2 in buildInputs.
+    retroclash-sim = addExtraLibrary pkgs.SDL2 super.retroclash-sim;
+
     git-annex = overrideCabal (drv: {
       # We can't use testFlags since git-annex side steps the Cabal test mechanism
       preCheck = drv.preCheck or "" + ''
