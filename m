From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.nfd: update to latest, enable strictDeps
Date: Fri, 27 Feb 2026 18:14:37 +0000
Message-ID: <494892.patch.54ac4a74c4cd@nixpkgs.nixlore.dev>
In-Reply-To: <494892@nixpkgs.nixlore.dev>
References: <494892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494892/commits/54ac4a74c4cd667292a606bc619c2299bf424bde
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/nfd/default.nix  | 6 +++---
 pkgs/development/lua-modules/nfd/zenity.patch | 8 ++++----
 pkgs/development/lua-modules/overrides.nix    | 4 ----
 3 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
index 16e29d6cffcf..0336fdce6c64 100644
--- a/pkgs/development/lua-modules/nfd/default.nix
+++ b/pkgs/development/lua-modules/nfd/default.nix
@@ -15,8 +15,8 @@ buildLuarocksPackage {
   src = fetchFromGitHub {
     owner = "Vexatos";
     repo = "nativefiledialog";
-    rev = "2f74a5758e8df9b27158d444953697bc13fe90d8";
-    sha256 = "1f52mb0s9zrpsqjp10bx92wzqmy1lq7fg1fk1nd6xmv57kc3b1qv";
+    rev = "bea4560b9269bdc142fef946ccd8682450748958";
+    hash = "sha256-veCLHTmZU4puZW0NHeWFZa80XKc6w6gxVLjyBmTrejg=";
     fetchSubmodules = true;
   };
 
@@ -36,7 +36,7 @@ buildLuarocksPackage {
   '';
 
   doInstallCheck = true;
-  installCheckInputs = [ lua.pkgs.busted ];
+  nativeInstallCheckInputs = [ lua.pkgs.busted ];
   installCheckPhase = ''
     busted lua/spec/
   '';
diff --git a/pkgs/development/lua-modules/nfd/zenity.patch b/pkgs/development/lua-modules/nfd/zenity.patch
index 59a91e0e546c..5a16ad62a918 100644
--- a/pkgs/development/lua-modules/nfd/zenity.patch
+++ b/pkgs/development/lua-modules/nfd/zenity.patch
@@ -1,13 +1,13 @@
 diff --git a/lua/Makefile.linux b/lua/Makefile.linux
-index 9f5aa68..77660d4 100644
+index 7afda4c..87b4a11 100644
 --- a/lua/Makefile.linux
 +++ b/lua/Makefile.linux
-@@ -37,5 +37,5 @@ nfd_zenity.o: src/nfd_zenity.c
+@@ -37,5 +37,5 @@ clean:
  clean: 
  	rm nfd_common.o nfd_gtk.o nfd_wrap_lua.o nfd.so
  
--install: nfd.so
--	cp nfd.so $(INST_LIBDIR)
+-install: nfd.so nfd_zenity.so
+-	cp nfd.so nfd_zenity.so $(INST_LIBDIR)
 +install:
 +	cp nfd*.so $(INST_LIBDIR)
 diff --git a/lua/nfd-scm-1.rockspec b/lua/nfd-scm-1.rockspec
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index bdbe2f6a4545..5b455679b365 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -842,10 +842,6 @@ in
     '';
   });
 
-  nfd = prev.nfd.overrideAttrs {
-    strictDeps = false;
-  };
-
   nlua = prev.nlua.overrideAttrs {
 
     # patchShebang removes the nvim in nlua's shebang so we hardcode one
