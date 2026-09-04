From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ocamlPackages.ocaml-solo5: collect sysroots and restore threads META
Date: Fri, 04 Sep 2026 14:59:05 +0000
Message-ID: <559923.patch.d16b93e14ce0@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/d16b93e14ce0881b25a5ca2a92352af91edbd76d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-solo5/default.nix       |  9 +++++++++
 .../ocaml-modules/ocaml-solo5/setup-hook.sh     | 17 ++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
index db7580eb6bd3..e0111885d9d4 100644
--- a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
@@ -84,6 +84,15 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   checkTarget = "test";
 
+  # 1.3.5 stopped installing a threads META (mirage/ocaml-solo5#187)
+  # findlib 1.9.8 `ocamlfind ocamlopt` exits when no threads package is found
+  # which breaks C stubs built with it, e.g. mirage-solo5 bindings
+  # drop once findlib has ocaml/ocamlfind@aedee07
+  postInstall = ''
+    mkdir -p $out/lib/ocaml-solo5/lib/threads
+    echo 'type_of_threads = "posix"' > $out/lib/ocaml-solo5/lib/threads/META
+  '';
+
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh b/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh
index a4a15f866936..06a5beeccb4f 100644
--- a/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh
@@ -3,6 +3,20 @@
 # dune setup with solo5 toolchain
 # etc.
 
+# dune installs packages built in a toolchain context under
+# <libdir>/../solo5-sysroot/lib
+# collect them from build inputs
+addSolo5Sysroot() {
+    local d
+    for d in "$1"/lib/ocaml/*/solo5-sysroot/lib; do
+        if [ -d "$d" ]; then
+            solo5Sysroots="${solo5Sysroots-}${solo5Sysroots:+:}$d"
+        fi
+    done
+}
+
+addEnvHooks "$targetOffset" addSolo5Sysroot
+
 exportSolo5FindlibConf() {
     command -v ocamlfind >/dev/null || return 0
 
@@ -15,7 +29,8 @@ exportSolo5FindlibConf() {
     cat "$baseconf" > "$confdir/findlib.conf"
     cp "${baseconf%/*}/findlib.conf.d/"*.conf "$confdir/findlib.conf.d/" 2>/dev/null || true
 
-    sed -e "s|^path(solo5) = \"\(.*\)\"|path(solo5) = \"\1${OCAMLPATH:+:${OCAMLPATH%:}}\"|" \
+    # sysroots before OCAMLPATH so target builds shadow host builds
+    sed -e "s|^path(solo5) = \"\(.*\)\"|path(solo5) = \"\1${solo5Sysroots:+:${solo5Sysroots}}${OCAMLPATH:+:${OCAMLPATH%:}}\"|" \
         "@out@/lib/findlib.conf.d/solo5.conf" \
         > "$confdir/findlib.conf.d/solo5.conf"
 
