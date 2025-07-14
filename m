From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 15:35:46 +0000
Message-ID: <425126.patch.9fbc268a9e61@nixpkgs.nixlore.dev>
In-Reply-To: <425126@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126/commits/9fbc268a9e61a56d5ec4de937eb88893e1aa3646
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index eeb1fd0b633d..baae48d64427 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -966,7 +966,8 @@ in
 
   rocks-dev-nvim = prev.rocks-dev-nvim.overrideAttrs (oa: {
 
-    doCheck = true;
+    # E5113: Error while calling lua chunk [...] pl.path requires LuaFileSystem
+    doCheck = luaOlder "5.2";
     nativeCheckInputs = [
       final.nlua
       final.busted
