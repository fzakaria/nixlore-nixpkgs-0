From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/85] pnpm-fixup-state-db: scrub checkedAt in sideEffects entries
Date: Sun, 24 May 2026 16:41:40 +0000
Message-ID: <523674.patch.05905beb4f78@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/05905beb4f789a06fee05756ab532a75f52ae105
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v11 store index can contain a sideEffects map alongside the top-level files map, where each value is { added: Map<path, FileMetadata>, deleted?: string[] }. The previous fixup only zeroed checkedAt on top-level files, leaving sideEffects[*].added.checkedAt timestamps in the SQLite store, which caused fetchPnpmDeps tarballs to vary across builders for any package with native postinstall side effects.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../pn/pnpm-fixup-state-db/src/index.ts       | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
index 648af50f3545..5e82074ec069 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
@@ -5,10 +5,29 @@ interface FileMetadata {
     checkedAt: number;
 }
 
+interface SideEffectDiff {
+    added?: Map<string, FileMetadata>;
+    deleted?: string[];
+}
+
 interface Metadata {
     files: Map<string, FileMetadata>;
+    sideEffects?: Map<string, SideEffectDiff>;
 }
 
+const zeroCheckedAt = (files: Map<string, FileMetadata>): Map<string, FileMetadata> => {
+    const out = new Map<string, FileMetadata>();
+    for (const [path, metadata] of files.entries()) {
+        out.set(path, { ...metadata, checkedAt: 0 });
+    }
+    return out;
+};
+
+const scrubSideEffect = (diff: SideEffectDiff): SideEffectDiff => ({
+    ...diff,
+    ...(diff.added instanceof Map ? { added: zeroCheckedAt(diff.added) } : {}),
+});
+
 function validateMetadata(data: unknown): data is Metadata {
     return (data as Metadata).files instanceof Map;
 }
@@ -34,18 +53,20 @@ const main = () => {
         console.debug(`Data of ${key}:`, data);
         throw new Error(`Failed to read data for ${key}`);
     }
-    const newFiles = new Map<string, FileMetadata>();
-    for (const [path, metadata] of data.files.entries()) {
-        newFiles.set(path, {
-            ...metadata,
-            checkedAt: 0,
-        });
+    const newFiles = zeroCheckedAt(data.files);
+    let newSideEffects: Metadata["sideEffects"];
+    if (data.sideEffects instanceof Map) {
+        newSideEffects = new Map<string, SideEffectDiff>();
+        for (const [sideEffectKey, diff] of data.sideEffects.entries()) {
+            newSideEffects.set(sideEffectKey, scrubSideEffect(diff));
+        }
     }
     newEntries.push({
         key,
         buffer: packToShared({
             ...data,
             files: newFiles,
+            ...(newSideEffects ? { sideEffects: newSideEffects } : {}),
         } as Metadata)
     });
   }
