From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.retroclash-sim: fix linking on darwin
Date: Mon, 07 Dec 2026 00:53:06 +0000
Message-ID: <598531.patch.8109c90f0b3e@nixpkgs.nixlore.dev>
In-Reply-To: <598531@nixpkgs.nixlore.dev>
References: <598531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598531/commits/8109c90f0b3eb399921b074d9f2e7cdb7a1c847a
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
