From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x32edit,m32edit: fix launch
Date: Sun, 25 Oct 2026 14:04:04 +0000
Message-ID: <578810.patch.d7e64e9c1bd6@nixpkgs.nixlore.dev>
In-Reply-To: <578810@nixpkgs.nixlore.dev>
References: <578810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578810/commits/d7e64e9c1bd64ddfd1b6dabbac6b50d038b4f242
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when /lib and /lib64 don't exist on the host
---
 pkgs/applications/audio/midas/generic.nix | 40 ++++++++++++++++++-----
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
index fdb60633f2dc..cf84b4ddb8f7 100644
--- a/pkgs/applications/audio/midas/generic.nix
+++ b/pkgs/applications/audio/midas/generic.nix
@@ -42,16 +42,40 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp ${type}-Edit $out/bin/.${finalAttrs.pname}
 
-    cat >$out/bin/${finalAttrs.pname} <<EOF
-    #!${runtimeShell} -eu
-    exec ${lib.getExe bubblewrap} \
-      --dev-bind / / \
-      --ro-bind "${debian}/lib" /lib \
-      --ro-bind "${debian}/lib64" /lib64 \
+    cat >$out/bin/${finalAttrs.pname} <<'EOF'
+    #!@runtimeShell@
+    set -eu
+
+    # Build the sandbox root from scratch (bwrap's default tmpfs root), so
+    # mountpoints for /lib and /lib64 are created there instead of on the
+    # host's real root, where unprivileged users can't write.
+    args=()
+    for p in /*; do
+      case "$p" in
+        /lib|/lib64|/usr) continue ;;
+      esac
+      if [ -L "$p" ]; then
+        args+=(--symlink "$(readlink "$p")" "$p")
+      else
+        args+=(--dev-bind "$p" "$p")
+      fi
+    done
+
+    exec @bwrap@ \
+      "''${args[@]}" \
+      --ro-bind "@debian@/lib" /lib \
+      --ro-bind "@debian@/lib64" /lib64 \
       --tmpfs /usr \
-      --ro-bind "${debian}/usr/lib" /usr/lib \
-      $out/bin/.${finalAttrs.pname}
+      --ro-bind "@debian@/usr/lib" /usr/lib \
+      "@out@/bin/.@pname@" "$@"
     EOF
+
+    substituteInPlace $out/bin/${finalAttrs.pname} \
+      --subst-var-by runtimeShell "${runtimeShell}" \
+      --subst-var-by bwrap "${lib.getExe bubblewrap}" \
+      --subst-var-by debian "${debian}" \
+      --subst-var-by out "$out" \
+      --subst-var-by pname "${finalAttrs.pname}"
     chmod 755 $out/bin/${finalAttrs.pname}
   '';
 
