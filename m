From: "satstack" <138424737+satstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] albyhub: add startup test
Date: Fri, 12 Jun 2026 17:01:43 +0000
Message-ID: <531083.patch.f77a26049320@nixpkgs.nixlore.dev>
In-Reply-To: <531083@nixpkgs.nixlore.dev>
References: <531083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531083/commits/f77a2604932049d0cbd5e933f2d2609217e04bc5
X-GitHub-Login: satstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albyhub/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
index ce6be1ec5718..b7b200b5e9f5 100644
--- a/pkgs/by-name/al/albyhub/package.nix
+++ b/pkgs/by-name/al/albyhub/package.nix
@@ -8,6 +8,7 @@
   yarn,
   stdenv,
   makeWrapper,
+  runCommand,
   callPackage,
 }:
 
@@ -98,6 +99,41 @@ buildGoModule (finalAttrs: {
     } $out/bin/albyhub
   '';
 
+  passthru.tests.startup = runCommand "${finalAttrs.pname}-startup-test" { } ''
+    export HOME="$TMPDIR"
+    export AUTO_LINK_ALBY_ACCOUNT=false
+    export WORK_DIR="$TMPDIR/albyhub"
+    export DATABASE_URI="$WORK_DIR/nwc.db"
+    export PORT=8099
+    export LDK_LOG_LEVEL=2
+    export LOG_LEVEL=5
+
+    mkdir -p "$WORK_DIR"
+
+    ${lib.getExe finalAttrs.finalPackage} > "$TMPDIR/albyhub.log" 2>&1 &
+    pid=$!
+    trap 'kill "$pid" 2>/dev/null || true' EXIT
+
+    for _ in $(seq 1 30); do
+      if grep -q "http server started" "$TMPDIR/albyhub.log"; then
+        touch "$out"
+        exit 0
+      fi
+
+      if ! kill -0 "$pid" 2>/dev/null; then
+        echo "albyhub exited before startup" >&2
+        cat "$TMPDIR/albyhub.log" >&2
+        exit 1
+      fi
+
+      sleep 1
+    done
+
+    echo "timed out waiting for albyhub to start" >&2
+    cat "$TMPDIR/albyhub.log" >&2
+    exit 1
+  '';
+
   meta = {
     description = "Control lightning wallets over nostr";
     homepage = "https://github.com/getAlby/hub";
