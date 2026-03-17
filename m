From: "Else Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-required-mounts: "symlink_parents" -> "symlink_targets"
Date: Tue, 17 Mar 2026 17:41:51 +0000
Message-ID: <500772.patch.5eb11c60b262@nixpkgs.nixlore.dev>
In-Reply-To: <500772@nixpkgs.nixlore.dev>
References: <500772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500772/commits/5eb11c60b262ce03b25a4846c53c7cc82cdb65fc
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Equivalent/dual view but probably more consistent and intuitive
---
 .../nix_required_mounts.py                    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
index 5223eea91a27..1b870dcd527e 100644
--- a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
+++ b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
@@ -49,7 +49,7 @@ parser.add_argument(
 parser.add_argument("-v", "--verbose", action="count", default=0)
 
 
-def symlink_parents(p: Path) -> List[Path]:
+def symlink_targets(p: Path) -> List[Path]:
     """
     >>> from pathlib import Path
     >>> from tempfile import TemporaryDirectory
@@ -57,17 +57,17 @@ def symlink_parents(p: Path) -> List[Path]:
     ...     Path(d, "a").touch()
     ...     Path(d, "b").symlink_to("a")
     ...     Path(d, "c").symlink_to(Path(d, "b"))
-    ...     parents = [str(p).replace(d, "$TMPDIR") for p in symlink_parents(Path(d, "c"))]
-    >>> parents
+    ...     targets = [str(p).replace(d, "$TMPDIR") for p in symlink_targets(Path(d, "c"))]
+    >>> targets
     ['$TMPDIR/b', '$TMPDIR/a']
     """
     out = []
     while p.is_symlink():
-        parent = p.readlink()
-        if parent.is_absolute():
-            p = parent
+        target = p.readlink()
+        if target.is_absolute():
+            p = target
         else:
-            p = p.parent / parent
+            p = p.parent / target
             p = p.absolute()
         if p in out:
             break
@@ -209,9 +209,9 @@ def entrypoint():
         for child in (
             host_path.iterdir() if host_path.is_dir() else [host_path]
         ):
-            for parent in symlink_parents(child):
-                parent_str = parent.absolute().as_posix()
-                queue.append((parent_str, parent_str, follow_symlinks))
+            for target in symlink_targets(child):
+                target_str = target.absolute().as_posix()
+                queue.append((target_str, target_str, follow_symlinks))
 
     # the pre-build-hook command
     if args.issue_command == "always" or (
