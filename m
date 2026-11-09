From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookorbit: 3.6.0 -> 3.8.0
Date: Mon, 09 Nov 2026 12:59:15 +0000
Message-ID: <585438.patch.4f8d35acff49@nixpkgs.nixlore.dev>
In-Reply-To: <585438@nixpkgs.nixlore.dev>
References: <585438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585438/commits/4f8d35acff498b226aeaa5f6a5bd31832d559c27
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 33 +++------------------------
 1 file changed, 3 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index ee2c8e5996b5..25cff2ad3dc2 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bookorbit";
-  version = "3.6.0";
+  version = "3.8.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bookorbit";
     repo = "bookorbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IVBq4XnXS6AY6YoJanlf2yg7g3d9XMqWIcxA8LMCs4k=";
+    hash = "sha256-dz/ctTLvI99mi9O9ABKFjDU4xF/Q0CiUAPecw+oz6zc=";
   };
 
   pnpmWorkspaces = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-+xgLRlqOxSCGvEjGT+x6iu+C7n8wrJf7mIc3TqV1iTM=";
+    hash = "sha256-N9c6l+ub+1NobtsCK3WSOlKyw7ol5e9RC4DWY9lubR0=";
   };
 
   nativeBuildInputs = [
@@ -56,33 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # @swc/core >= 1.16 ships its native addon as a self-loading ELF carrier
-    # with a zstd "SWCNZSTD" payload embedded in a read-only section. On load
-    # the addon self-extracts into a per-user cache and refuses to load unless
-    # that cache root *and every one of its ancestors* is owned by the
-    # effective uid or root and is not group/other-writable
-    # (crates/swc_native_addon/src/platform/unix.rs, secure_cache_root). The
-    # nix sandbox root "/" is owned by an unmapped uid, so no
-    # SWC_NATIVE_BINDING_CACHE location can satisfy the check, and the
-    # SWC_NATIVE_BINDING_CACHE_SKIP_SECURITY_CHECK opt-out only exists in
-    # @swc/core >= 1.16.17. Overwrite each carrier with its decoded raw addon:
-    # the raw N-API addon loads directly, exactly as pre-1.16 swc shipped it.
-    # The payload lives in a read-only section as a v1 header (magic, version
-    # 1, 96-byte header size) followed by the raw addon as a zstd frame.
-    find node_modules -name 'swc.*.node' -exec node -e '
-      const fs = require("node:fs"), z = require("node:zlib");
-      const signature = Buffer.from("SWCNZSTD\x01\x00\x60\x00", "latin1");
-      for (const p of process.argv.slice(1)) {
-        const b = fs.readFileSync(p);
-        const i = b.indexOf(signature);
-        if (i < 0) continue;
-        const frameLen = Number(b.readBigUInt64LE(i + 16));
-        const raw = z.zstdDecompressSync(b.subarray(i + 96, i + 96 + frameLen));
-        fs.chmodSync(p, 0o644);
-        fs.writeFileSync(p, raw);
-      }
-    ' {} +
-
     # ora's spinner hangs in the non-TTY sandbox without CI set.
     export CI=1
     pnpm --filter client run build-only
