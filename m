From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/meta: remove pname fallback in lib.getExe
Date: Sun, 01 Nov 2026 17:12:24 +0000
Message-ID: <581840.patch.c93c962f0c6e@nixpkgs.nixlore.dev>
In-Reply-To: <581840@nixpkgs.nixlore.dev>
References: <581840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581840/commits/c93c962f0c6eea713ac6d2b765d3f92a1dd5ff5e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 +-
 lib/meta.nix                         | 12 +++---------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 5592ab3217dc..c1926b3feb24 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -49,7 +49,7 @@
 
 ### Breaking changes {#sec-nixpkgs-release-27.05-lib-breaking}
 
-- Create the first release note entry in this section!
+- `lib.getExe drv` no longer falls back to `drv.pname` when `drv.meta.mainProgram` is unset, `mainProgram` is now required.
 
 
 ### Deprecations {#sec-nixpkgs-release-27.05-lib-deprecations}
diff --git a/lib/meta.nix b/lib/meta.nix
index c87b2d735489..40adb5f936d8 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -525,15 +525,9 @@ rec {
   getExe =
     x:
     getExe' x (
-      x.meta.mainProgram or (
-        # This could be turned into an error when 23.05 is at end of life
-        lib.warn
-          "getExe: Package ${
-            lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name
-          } does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo \"bar\"."
-          lib.getName
-          x
-      )
+      x.meta.mainProgram or (throw "getExe: Package ${
+        lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name
+      } does not have the meta.mainProgram attribute. If the package has a main program, please set `meta.mainProgram` in its definition to make this error go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' (prime) to specify the name to the program, such as lib.getExe' foo \"bar\".")
     );
 
   /**
