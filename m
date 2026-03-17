From: "Else Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! nix-required-mounts: fix symlink_parents()
Date: Tue, 17 Mar 2026 17:41:52 +0000
Message-ID: <500772.patch.3b46d2340484@nixpkgs.nixlore.dev>
In-Reply-To: <500772@nixpkgs.nixlore.dev>
References: <500772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500772/commits/3b46d2340484af49781c2694e74a2311217122c2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-required-mounts/nix_required_mounts.py   | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
index 1b870dcd527e..9d41d905c790 100644
--- a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
+++ b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
@@ -57,11 +57,23 @@ def symlink_targets(p: Path) -> List[Path]:
     ...     Path(d, "a").touch()
     ...     Path(d, "b").symlink_to("a")
     ...     Path(d, "c").symlink_to(Path(d, "b"))
-    ...     targets = [str(p).replace(d, "$TMPDIR") for p in symlink_targets(Path(d, "c"))]
-    >>> targets
+    ...     targets = symlink_targets(Path(d, "c"))
+    >>> [str(p).replace(d, "$TMPDIR") for p in targets]
     ['$TMPDIR/b', '$TMPDIR/a']
+    >>> with TemporaryDirectory() as d:
+    ...     Path(d, "a").symlink_to("b")
+    ...     Path(d, "b").symlink_to("a")
+    ...     targets = symlink_targets(Path(d, "b"))
+    >>> [str(p).replace(d, "$TMPDIR") for p in targets]
+    ['$TMPDIR/a', '$TMPDIR/b']
+    >>> with TemporaryDirectory() as d:
+    ...     Path(d, "a").touch()
+    ...     targets = symlink_targets(Path(d, "a"))
+    >>> targets
+    []
     """
     out = []
+    p = p.absolute()
     while p.is_symlink():
         target = p.readlink()
         if target.is_absolute():
