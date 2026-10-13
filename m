From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bookorbit: Fix build with NestJS 12
Date: Tue, 13 Oct 2026 22:19:30 +0000
Message-ID: <573797.patch.d80dab63cbc7@nixpkgs.nixlore.dev>
In-Reply-To: <573797@nixpkgs.nixlore.dev>
References: <573797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573797/commits/d80dab63cbc72af29a0d20289c35258d2b4758be
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will be able to drop the ugly find once @swc/core is at a newer
version and we can set the env variable instead. The implementation is
agent-generated.

Assisted-by: OpenCode Big Pickle
---
 pkgs/by-name/bo/bookorbit/package.nix | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index 9018eb86933c..a041be80e5eb 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -55,6 +55,35 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # @swc/core >= 1.16 ships its native addon as a self-loading ELF carrier
+    # with a zstd "SWCNZSTD" payload embedded in a read-only section. On load
+    # the addon self-extracts into a per-user cache and refuses to load unless
+    # that cache root *and every one of its ancestors* is owned by the
+    # effective uid or root and is not group/other-writable
+    # (crates/swc_native_addon/src/platform/unix.rs, secure_cache_root). The
+    # nix sandbox root "/" is owned by an unmapped uid, so no
+    # SWC_NATIVE_BINDING_CACHE location can satisfy the check, and the
+    # SWC_NATIVE_BINDING_CACHE_SKIP_SECURITY_CHECK opt-out only exists in
+    # @swc/core >= 1.16.17. Overwrite each carrier with its decoded raw addon:
+    # the raw N-API addon loads directly, exactly as pre-1.16 swc shipped it.
+    # The payload lives in a read-only section as a v1 header (magic, version
+    # 1, 96-byte header size) followed by the raw addon as a zstd frame.
+    find node_modules -name 'swc.*.node' -exec node -e '
+      const fs = require("node:fs"), z = require("node:zlib");
+      const signature = Buffer.from("SWCNZSTD\x01\x00\x60\x00", "latin1");
+      for (const p of process.argv.slice(1)) {
+        const b = fs.readFileSync(p);
+        const i = b.indexOf(signature);
+        if (i < 0) continue;
+        const frameLen = Number(b.readBigUInt64LE(i + 16));
+        const raw = z.zstdDecompressSync(b.subarray(i + 96, i + 96 + frameLen));
+        fs.chmodSync(p, 0o644);
+        fs.writeFileSync(p, raw);
+      }
+    ' {} +
+
+    # ora's spinner hangs in the non-TTY sandbox without CI set.
+    export CI=1
     pnpm --filter client run build-only
     pnpm --filter server run build
 
