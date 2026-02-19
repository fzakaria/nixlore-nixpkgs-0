From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] ccl: move env variables into env, use finalAttrs
Date: Thu, 19 Feb 2026 22:54:24 +0000
Message-ID: <492288.patch.60c6ce0d0997@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/60c6ce0d0997bf0303497a849115fe8350a80138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ccl/default.nix | 28 ++++++++++++----------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/ccl/default.nix b/pkgs/development/compilers/ccl/default.nix
index bfa830112008..27112bb15512 100644
--- a/pkgs/development/compilers/ccl/default.nix
+++ b/pkgs/development/compilers/ccl/default.nix
@@ -43,12 +43,12 @@ let
       or (throw "missing source url for platform ${stdenv.hostPlatform.system}");
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ccl";
   version = "1.13";
 
   src = fetchurl {
-    url = "https://github.com/Clozure/ccl/releases/download/v${version}/ccl-${version}-${cfg.arch}.tar.gz";
+    url = "https://github.com/Clozure/ccl/releases/download/v${finalAttrs.version}/ccl-${finalAttrs.version}-${cfg.arch}.tar.gz";
     sha256 = cfg.sha256;
   };
 
@@ -64,13 +64,15 @@ stdenv.mkDerivation rec {
         m4
       ];
 
-  CCL_RUNTIME = cfg.runtime;
-  CCL_KERNEL = cfg.kernel;
+  env = {
+    CCL_RUNTIME = cfg.runtime;
+    CCL_KERNEL = cfg.kernel;
+  };
 
   postPatch =
     if stdenv.hostPlatform.isDarwin then
       ''
-        substituteInPlace lisp-kernel/${CCL_KERNEL}/Makefile \
+        substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
           --replace "M4 = gm4"   "M4 = m4" \
           --replace "dtrace"     "/usr/sbin/dtrace" \
           --replace "/bin/rm"    "${coreutils}/bin/rm" \
@@ -81,7 +83,7 @@ stdenv.mkDerivation rec {
       ''
     else
       ''
-        substituteInPlace lisp-kernel/${CCL_KERNEL}/Makefile \
+        substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
           --replace "/bin/rm"    "${coreutils}/bin/rm" \
           --replace "/bin/echo"  "${coreutils}/bin/echo"
 
@@ -90,10 +92,10 @@ stdenv.mkDerivation rec {
       '';
 
   buildPhase = ''
-    make -C lisp-kernel/${CCL_KERNEL} clean
-    make -C lisp-kernel/${CCL_KERNEL} all
+    make -C lisp-kernel/${finalAttrs.env.CCL_KERNEL} clean
+    make -C lisp-kernel/${finalAttrs.env.CCL_KERNEL} all
 
-    ./${CCL_RUNTIME} -n -b -e '(ccl:rebuild-ccl :full t)' -e '(ccl:quit)'
+    ./${finalAttrs.env.CCL_RUNTIME} -n -b -e '(ccl:rebuild-ccl :full t)' -e '(ccl:quit)'
   '';
 
   installPhase = ''
@@ -101,9 +103,9 @@ stdenv.mkDerivation rec {
     cp -r .  "$out/share/ccl-installation"
 
     mkdir -p "$out/bin"
-    echo -e '#!${runtimeShell}\n'"$out/share/ccl-installation/${CCL_RUNTIME}"' "$@"\n' > "$out"/bin/"${CCL_RUNTIME}"
-    chmod a+x "$out"/bin/"${CCL_RUNTIME}"
-    ln -s "$out"/bin/"${CCL_RUNTIME}" "$out"/bin/ccl
+    echo -e '#!${runtimeShell}\n'"$out/share/ccl-installation/${finalAttrs.env.CCL_RUNTIME}"' "$@"\n' > "$out"/bin/"${finalAttrs.env.CCL_RUNTIME}"
+    chmod a+x "$out"/bin/"${finalAttrs.env.CCL_RUNTIME}"
+    ln -s "$out"/bin/"${finalAttrs.env.CCL_RUNTIME}" "$out"/bin/ccl
   '';
 
   hardeningDisable = [ "format" ];
@@ -118,4 +120,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.lisp ];
     platforms = lib.attrNames options;
   };
-}
+})
