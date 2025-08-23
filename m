From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.lux-lua: symlink lua version directory
Date: Sat, 23 Aug 2025 19:56:57 +0000
Message-ID: <436277.patch.4972897414a7@nixpkgs.nixlore.dev>
In-Reply-To: <436277@nixpkgs.nixlore.dev>
References: <436277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436277/commits/4972897414a74111c1d3ac3927c23cd1788a4930
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/lux-lua.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index 09a0efd15cec..120b7fc3a231 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -67,6 +67,8 @@ rustPlatform.buildRustPackage rec {
     runHook preInstall
     cp -r target/dist/share $out
     cp -r target/dist/lib $out
+    mkdir -p $out/lib/lua
+    ln -s $out/share/lux-lua/${luaVersionDir} $out/lib/lua/${luaVersionDir}
     runHook postInstall
   '';
 
