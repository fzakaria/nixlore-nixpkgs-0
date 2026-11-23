From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eli: enable structuredAttrs
Date: Mon, 23 Nov 2026 16:06:12 +0000
Message-ID: <592174.patch.a0b1ae843ca1@nixpkgs.nixlore.dev>
In-Reply-To: <592174@nixpkgs.nixlore.dev>
References: <592174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592174/commits/a0b1ae843ca1bb7046d382f15016132d463a3b25
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eli/package.nix | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index ca184d58a684..fc8d51d28761 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -68,21 +68,21 @@ stdenv.mkDerivation (finalAttrs: {
   # skip interactive browser check
   buildFlags = [ "nobrowsers" ];
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: cexp.o:(.bss+0x40): multiple definition of `obstck'; cccp.o:(.bss+0x0): first defined here
-  # Workaround build failure on "function definitions with identifier lists":
-  #   C23 throws errors on "function definitions with identifier lists". As it is pervasively used
-  #   in the upstream codebase, it's impossible to fix that legacy syntax without a full treewide
-  #   refactor. So the currently fix is to pin the standard to C17.
-  env.NIX_CFLAGS_COMPILE = "-fcommon --std=gnu17";
+  configureFlags = [
+    "--with-tcltk=${tcl} ${tk_combined}"
+    "--with-curses=${curses_combined}"
+  ];
 
-  preConfigure = ''
-    configureFlagsArray=(
-      --with-tcltk="${tcl} ${tk_combined}"
-      --with-curses="${curses_combined}"
-    )
-    export ODIN_LOCALIPC=1
-  '';
+  env = {
+    # Workaround build failure on -fno-common toolchains:
+    #   ld: cexp.o:(.bss+0x40): multiple definition of `obstck'; cccp.o:(.bss+0x0): first defined here
+    # Workaround build failure on "function definitions with identifier lists":
+    #   C23 throws errors on "function definitions with identifier lists". As it is pervasively used
+    #   in the upstream codebase, it's impossible to fix that legacy syntax without a full treewide
+    #   refactor. So the currently fix is to pin the standard to C17.
+    NIX_CFLAGS_COMPILE = "-fcommon --std=gnu17";
+    ODIN_LOCALIPC = 1;
+  };
 
   postInstall = ''
     wrapProgram "$out/bin/eli" \
@@ -97,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
     $out/bin/eli "!ls"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Translator Construction Made Easy";
     longDescription = ''
