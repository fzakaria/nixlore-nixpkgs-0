From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] shoko: add shokofin to the plugin test
Date: Wed, 14 Jan 2026 18:52:26 +0000
Message-ID: <480118.patch.7dceabe24391@nixpkgs.nixlore.dev>
In-Reply-To: <480118@nixpkgs.nixlore.dev>
References: <480118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480118/commits/7dceabe243911b78bd9ac794c544eb9da379f250
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/shoko.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
index dfddc19b83c5..eb6b4897d51a 100644
--- a/nixos/tests/shoko.nix
+++ b/nixos/tests/shoko.nix
@@ -33,7 +33,11 @@
       nodes.machine = {
         services.shoko = {
           enable = true;
-          plugins = [ pkgs.luarenamer ];
+          package = pkgs.shoko.override { withNet9 = true; };
+          plugins = with pkgs; [
+            luarenamer
+            shokofin
+          ];
         };
       };
 
