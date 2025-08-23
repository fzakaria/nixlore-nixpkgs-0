From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.lux-lua: add lua to propagatedBuildInputs
Date: Sat, 23 Aug 2025 19:56:58 +0000
Message-ID: <436277.patch.d521659af708@nixpkgs.nixlore.dev>
In-Reply-To: <436277@nixpkgs.nixlore.dev>
References: <436277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436277/commits/d521659af708dbc3c2542b8a5371bfa20f034ddf
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/lux-lua.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index 120b7fc3a231..ec9b6a49f518 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -39,10 +39,13 @@ rustPlatform.buildRustPackage rec {
     gpgme
     libgit2
     libgpg-error
-    lua
     openssl
   ];
 
+  propagatedBuildInputs = [
+    lua
+  ];
+
   doCheck = false; # lux-lua tests are broken in nixpkgs
   useNextest = true;
   nativeCheckInputs = [
