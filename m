From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Revert "ngn-k: drop"
Date: Fri, 27 Nov 2026 17:33:17 +0000
Message-ID: <594272.patch.1be1018aa547@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/1be1018aa5479b675af6bd1cb518c6091b775651
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e82ce26603da9fa9051c1385fdd2c6cad8893c78.
---
 pkgs/by-name/ng/ngn-k/package.nix             | 64 +++++++++++++++++++
 pkgs/by-name/ng/ngn-k/repl-argv-1.patch       | 13 ++++
 pkgs/by-name/ng/ngn-k/repl-license-path.patch | 13 ++++
 pkgs/top-level/aliases.nix                    |  1 -
 4 files changed, 90 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ng/ngn-k/package.nix
 create mode 100644 pkgs/by-name/ng/ngn-k/repl-argv-1.patch
 create mode 100644 pkgs/by-name/ng/ngn-k/repl-license-path.patch

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
new file mode 100644
index 000000000000..92ab2e867624
--- /dev/null
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  runtimeShell,
+}:
+
+stdenv.mkDerivation {
+  pname = "ngn-k";
+  version = "0-unstable-2025-11-17";
+
+  src = fetchFromCodeberg {
+    owner = "ngn";
+    repo = "k";
+    rev = "717063f24921d5aff405a39cf7643efedb5bb365";
+    hash = "sha256-rUMi+VetQc139PjbFJXlSkmYEuK5wtM6LpQ/f1tcB1s=";
+  };
+
+  patches = [
+    ./repl-license-path.patch
+    ./repl-argv-1.patch
+  ];
+
+  postPatch = ''
+    # don't use hardcoded /bin/sh
+    for f in repl.k m.c;do
+      substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
+    done
+  '';
+
+  makeFlags = [ "-e" ];
+  buildFlags = [
+    "k"
+    "libk.so"
+  ];
+  checkTarget = "t";
+  doCheck = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  # TODO(@sternenseemann): package bulgarian translation
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 k "$out/bin/k"
+    install -Dm755 repl.k "$out/bin/k-repl"
+    install -Dm755 libk.so "$lib/lib/libk.so"
+    install -Dm644 k.h "$dev/include/k.h"
+    install -Dm644 LICENSE -t "$out/share/ngn-k"
+    substituteInPlace "$out/bin/k-repl" --replace-fail "#!k" "#!$out/bin/k"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple fast vector programming language";
+    homepage = "https://codeberg.org/ngn/k";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.sternenseemann ];
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+  };
+}
diff --git a/pkgs/by-name/ng/ngn-k/repl-argv-1.patch b/pkgs/by-name/ng/ngn-k/repl-argv-1.patch
new file mode 100644
index 000000000000..0e54a0845e4a
--- /dev/null
+++ b/pkgs/by-name/ng/ngn-k/repl-argv-1.patch
@@ -0,0 +1,13 @@
+diff --git a/repl.k b/repl.k
+index dc89832c..33780850 100755
+--- a/repl.k
++++ b/repl.k
+@@ -28,7 +28,7 @@ joinpath:{$[x~,".";y;"/"~*|x;x,y;x,"/",y]}
+ line0:{c:{0x07~*-2#*x}{(l;r):x;(1:1;r,,(-2_l))}/(x;());"\n"/(*|c),,*c}
+ line1:{$[#x;;:0];x:-1_x;$[(3>#x)&("\\"=*x)&~^(!cmds)?x 1;cmds[x 1]x 1;.[`1:(fmt;fmtx)[" "~*x]@.:;,x;{`0:`err[]}]];`1:prompt;1}
+ line:line1@line0@
+-$["repl.k"~basename`argv 1;{cmds::@[cmds;x[1]1;:;{y;`0:x}2_x]}'{(&x~\:80#"-")_x:(1+*&x~\:,"/")_-1_x}@0:`argv 1;];
++$["k-repl"~basename`argv 1;{cmds::@[cmds;x[1]1;:;{y;`0:x}2_x]}'{(&x~\:80#"-")_x:(1+*&x~\:,"/")_-1_x}@0:`argv 1;];
+ run:{`1:banner,prompt;{line@1:`}::/`;}
+ \d .
+ 
diff --git a/pkgs/by-name/ng/ngn-k/repl-license-path.patch b/pkgs/by-name/ng/ngn-k/repl-license-path.patch
new file mode 100644
index 000000000000..d3cd8c781b6b
--- /dev/null
+++ b/pkgs/by-name/ng/ngn-k/repl-license-path.patch
@@ -0,0 +1,13 @@
+diff --git a/repl.k b/repl.k
+index dc89832c..7a6e0dcf 100755
+--- a/repl.k
++++ b/repl.k
+@@ -21,7 +21,7 @@ tbl:{[w;u;x]h:`k'!x;d:`k''.x;W:(#'h)|/'#''d
+  r,par'dd[w-2]'sem/'+@[W;&~^`i`d?_@'.x;-:]$'d}
+ cell:{$[|/`i`d=@y;-x;x]$z}
+ par:{opn,x,cls}
+-cmds:(,"a")!{`1:1:joinpath[dirname`argv 0]"LICENSE";}
++cmds:(,"a")!{`1:1:joinpath[dirname`argv 0]"../share/ngn-k/LICENSE";}
+ basename:{*|"/"\x}
+ dirname:{$[#x:"/"/-1_"/"\x;x;,"."]}
+ joinpath:{$[x~,".";y;"/"~*|x;x,y;x,"/",y]}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4b04fd63e042..d1cd028665e5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1979,7 +1979,6 @@ mapAliases {
   nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
   nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
   nginxShibboleth = throw "'nginxShibboleth' was removed. Add the shibboleth module yourself via services.nginx.modules."; # Added 2026-10-19
-  ngn-k = throw "'ngn-k' doesn't build with glibc 2.44 and upstream claims that the implementation is no longer supported"; # Added 2026-09-03
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
   nh-unwrapped = throw "`nh-unwrapped` has been removed as it was no longer needed, please use `nh` directly"; # Added 2026-10-30
   nhentai = warnAlias "'nhentai' has been renamed to 'doujinshi-dl'" pkgs.doujinshi-dl; # Added 2026-08-27
