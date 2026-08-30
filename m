From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNeovimPlugin: fix doubled version string
Date: Sun, 30 Aug 2026 14:32:22 +0000
Message-ID: <558059.patch.c40be2b8ad36@nixpkgs.nixlore.dev>
In-Reply-To: <558059@nixpkgs.nixlore.dev>
References: <558059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558059/commits/c40be2b8ad363165d4cef91c8182deec18ab6b3d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/build-neovim-plugin.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 4ed1b6badb73..55f9a3e8218a 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -44,7 +44,11 @@ let
         nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
           lua.pkgs.luarocksMoveDataFolder
         ];
-        version = "${originalLuaDrv.version}-unstable-${old.version}";
+        version =
+          if attrs ? version then
+            "${originalLuaDrv.version}-unstable-${attrs.version}"
+          else
+            originalLuaDrv.version;
         __intentionallyOverridingVersion = true;
       }
     )
