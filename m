From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ngn-k: drop patches
Date: Fri, 27 Nov 2026 17:33:19 +0000
Message-ID: <594272.patch.0f71549ccc24@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/0f71549ccc246def388e69f6fe803a890f7c542c
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix             | 12 ++++++------
 pkgs/by-name/ng/ngn-k/repl-argv-1.patch       | 13 -------------
 pkgs/by-name/ng/ngn-k/repl-license-path.patch | 13 -------------
 3 files changed, 6 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/ng/ngn-k/repl-argv-1.patch
 delete mode 100644 pkgs/by-name/ng/ngn-k/repl-license-path.patch

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index f09b5803f034..e50812579e6b 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  makeWrapper,
   runtimeShell,
 }:
 
@@ -16,10 +17,7 @@ stdenv.mkDerivation {
     hash = "sha256-rUMi+VetQc139PjbFJXlSkmYEuK5wtM6LpQ/f1tcB1s=";
   };
 
-  patches = [
-    ./repl-license-path.patch
-    ./repl-argv-1.patch
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   postPatch = ''
     # don't use hardcoded /bin/sh
@@ -48,11 +46,13 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
     install -Dm755 k "$out/bin/k"
-    install -Dm755 repl.k "$out/bin/k-repl"
+    install -Dm755 repl.k "$out/bin/repl.k"
     install -Dm755 libk.so "$lib/lib/libk.so"
     install -Dm644 k.h "$dev/include/k.h"
     install -Dm644 LICENSE -t "$out/share/ngn-k"
-    substituteInPlace "$out/bin/k-repl" --replace-fail "#!k" "#!$out/bin/k"
+    substituteInPlace "$out/bin/repl.k" --replace-fail "#!k" "#!$out/bin/k"
+    ln -s ../share/ngn-k/LICENSE "$out/bin/LICENSE"
+    makeWrapper "$out/bin/repl.k" "$out/bin/k-repl"
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ng/ngn-k/repl-argv-1.patch b/pkgs/by-name/ng/ngn-k/repl-argv-1.patch
deleted file mode 100644
index 0e54a0845e4a..000000000000
--- a/pkgs/by-name/ng/ngn-k/repl-argv-1.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/repl.k b/repl.k
-index dc89832c..33780850 100755
---- a/repl.k
-+++ b/repl.k
-@@ -28,7 +28,7 @@ joinpath:{$[x~,".";y;"/"~*|x;x,y;x,"/",y]}
- line0:{c:{0x07~*-2#*x}{(l;r):x;(1:1;r,,(-2_l))}/(x;());"\n"/(*|c),,*c}
- line1:{$[#x;;:0];x:-1_x;$[(3>#x)&("\\"=*x)&~^(!cmds)?x 1;cmds[x 1]x 1;.[`1:(fmt;fmtx)[" "~*x]@.:;,x;{`0:`err[]}]];`1:prompt;1}
- line:line1@line0@
--$["repl.k"~basename`argv 1;{cmds::@[cmds;x[1]1;:;{y;`0:x}2_x]}'{(&x~\:80#"-")_x:(1+*&x~\:,"/")_-1_x}@0:`argv 1;];
-+$["k-repl"~basename`argv 1;{cmds::@[cmds;x[1]1;:;{y;`0:x}2_x]}'{(&x~\:80#"-")_x:(1+*&x~\:,"/")_-1_x}@0:`argv 1;];
- run:{`1:banner,prompt;{line@1:`}::/`;}
- \d .
- 
diff --git a/pkgs/by-name/ng/ngn-k/repl-license-path.patch b/pkgs/by-name/ng/ngn-k/repl-license-path.patch
deleted file mode 100644
index d3cd8c781b6b..000000000000
--- a/pkgs/by-name/ng/ngn-k/repl-license-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/repl.k b/repl.k
-index dc89832c..7a6e0dcf 100755
---- a/repl.k
-+++ b/repl.k
-@@ -21,7 +21,7 @@ tbl:{[w;u;x]h:`k'!x;d:`k''.x;W:(#'h)|/'#''d
-  r,par'dd[w-2]'sem/'+@[W;&~^`i`d?_@'.x;-:]$'d}
- cell:{$[|/`i`d=@y;-x;x]$z}
- par:{opn,x,cls}
--cmds:(,"a")!{`1:1:joinpath[dirname`argv 0]"LICENSE";}
-+cmds:(,"a")!{`1:1:joinpath[dirname`argv 0]"../share/ngn-k/LICENSE";}
- basename:{*|"/"\x}
- dirname:{$[#x:"/"/-1_"/"\x;x;,"."]}
- joinpath:{$[x~,".";y;"/"~*|x;x,y;x,"/",y]}
