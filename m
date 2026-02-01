From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] macopix: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:16 +0000
Message-ID: <486055.patch.6d61f4b9fa97@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/6d61f4b9fa971702b17818298ec708ee05bb6419
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macopix/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/macopix/package.nix b/pkgs/by-name/ma/macopix/package.nix
index c25d32f1c0c8..c58355fd2299 100644
--- a/pkgs/by-name/ma/macopix/package.nix
+++ b/pkgs/by-name/ma/macopix/package.nix
@@ -32,12 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: dnd.o:src/main.h:136: multiple definition of
-  #     `MENU_EXT'; main.o:src/main.h:136: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  NIX_LDFLAGS = "-lX11";
+  env = {
+    # Workaround build failure on -fno-common toolchains:
+    #   ld: dnd.o:src/main.h:136: multiple definition of
+    #     `MENU_EXT'; main.o:src/main.h:136: first defined here
+    NIX_CFLAGS_COMPILE = "-fcommon";
+    NIX_LDFLAGS = "-lX11";
+  };
 
   nativeInstallCheckInputs = [
     versionCheckHook
