From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.fzy: simplify checkPhase
Date: Wed, 28 Jan 2026 20:14:50 +0000
Message-ID: <484846.patch.68f8ff969159@nixpkgs.nixlore.dev>
In-Reply-To: <484846@nixpkgs.nixlore.dev>
References: <484846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484846/commits/68f8ff969159bd5ca8bc526eccdd3b87af02ddf7
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index da2aaee483eb..575c78e6ac69 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -196,11 +196,6 @@ in
   fzy = prev.fzy.overrideAttrs {
     doCheck = true;
     nativeCheckInputs = [ final.busted ];
-    # Until https://github.com/swarn/fzy-lua/pull/8 is merged,
-    # we have to invoke busted manually
-    checkPhase = ''
-      busted
-    '';
   };
 
   grug-far-nvim = prev.grug-far-nvim.overrideAttrs {
