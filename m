From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Tue, 25 Aug 2026 01:06:42 +0000
Message-ID: <556272.patch.3c25e69ca86c@nixpkgs.nixlore.dev>
In-Reply-To: <556272@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272/commits/3c25e69ca86cb6990618b3a8862a9310687dfc1c
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

auto-patchelf links the first matching library it finds, so readdir
order decides which of two copies gets linked.

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5; Claude Opus 5.5, claude-opus-5-5; Claude Fable 5, claude-fable-5)
---
 .../au/auto-patchelf/source/auto-patchelf.py       |  7 +++++--
 pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh  | 14 ++++++++------
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index b16c98096360..bd0ca4ce7948 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -142,9 +142,12 @@ def osabi_are_compatible(wanted: str, got: str) -> bool:
     return wanted == got
 
 
-def glob(path: Path, pattern: str, recursive: bool) -> Iterator[Path]:
+def glob(path: Path, pattern: str, recursive: bool) -> list[Path]:
     if path.is_dir():
-        return path.rglob(pattern) if recursive else path.glob(pattern)
+        # readdir order is not reproducible; put a directory's own files first.
+        return sorted(
+            path.rglob(pattern) if recursive else path.glob(pattern),
+            key=lambda p: (p.parent.parts, p.name))
     else:
         # path.glob won't return anything if the path is not a directory.
         # We extend that behavior by matching the file name against the pattern.
diff --git a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
index 9f195ceead82..70b755192709 100644
--- a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
+++ b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
@@ -28,14 +28,16 @@ addAutoPatchelfSearchPath() {
         esac
     done
 
-    local dir=
+    local root dir
     while IFS= read -r -d '' dir; do
         extraAutoPatchelfLibs+=("$dir")
-    done <  <(find "$@" "${findOpts[@]}" \! -type d \
-            \( -name '*.so' -o -name '*.so.*' \) -print0 \
-            | sed -z 's#/[^/]*$##' \
-            | uniq -z
-        )
+    done <  <(for root in "$@"; do
+            find "$root" "${findOpts[@]}" \! -type d \
+                \( -name '*.so' -o -name '*.so.*' \) -print0 |
+                sed -z 's#/[^/]*$##' |
+                # find's order is not reproducible.
+                LC_ALL=C sort -z -u
+        done)
 }
 
 
