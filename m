From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: add section about `nukeReferences`
Date: Wed, 05 Aug 2026 10:33:48 +0000
Message-ID: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
In-Reply-To: <549486@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486/commits/e6356e1c28f6a07c47a87fbf917df386cc0f3974
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/build-support.md                 | 59 +++++++++++++++++++
 doc/redirects.json                            |  6 ++
 .../build-support/nuke-references/default.nix |  5 +-
 3 files changed, 66 insertions(+), 4 deletions(-)

diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index 1e4756d7f258..d56b90815d13 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -103,3 +103,62 @@ replaceVarsWith {
 
 This will make the resulting file executable, put it in `bin/say-goodbye` and set `meta` attributes respectively.
 :::
+
+## `pkgs.nukeReferences` {#pkgs-nukereferences}
+
+`nuke-refs` replaces unwanted Nix store references in a file.
+
+:::{.example #ex-pkgs-nuke-references}
+# Usage of `pkgs.nukeReferences`
+
+```nix
+{
+  stdenv,
+  nukeReferences,
+  libfoo,
+  libbar,
+}:
+stdenv.mkDerivation {
+  pname = "baz";
+  version = "1.0";
+  src = ./src;
+
+  nativeBuildInputs = [
+    nukeReferences
+    libfoo
+  ];
+  buildInputs = [ libbar ];
+
+  postFixup = ''
+    nuke-refs -e "$out" -e "${libbar}" "$out/lib/baz.so"
+  '';
+}
+```
+
+- `$out/lib/baz.so` links against `libbar`, so `libbar` is still needed at runtime.
+- `libfoo` was only needed at buildtime to build `baz.so`, but its path ended up embedded anyway.
+- `baz.so` also has its own install path, `$out/share/baz`, compiled in as a data directory, which is an intentional self-reference.
+- `-e "${libbar}"` keeps all `libbar` references.
+- `-e "$out"` keeps that self-reference to `$out`.
+
+`nuke-refs` replaces the `libfoo` reference, along with any other unwanted store path reference embedded in `$out/lib/baz.so`.
+For example:
+
+```
+/nix/store/lxra5fkapsdbdjqi6wa205s7vmqh1vxb-libfoo-1.2.3/lib/libfoo.so -> /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libfoo-1.2.3/lib/libfoo.so
+```
+:::
+
+[Nix scans all outputs for Nix store references, and registers them as runtime dependencies](https://nix.dev/manual/nix/stable/store/building.html#processing-outputs).
+Any reference left behind by a build tool, e.g. a compiler path embedded in a generated file, can therefore pull in a much larger closure than intended.
+Such references might even fail the build outright if it forms a reference cycle or violates [`disallowedReferences`](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-disallowedReferences).
+
+`nuke-refs [-e <path>]... file...` replaces unwanted references in each `file` in place.
+Pass one or more `-e path` arguments to keep certain store paths from being replaced.
+
+::: {.note}
+`nuke-refs` replaces the hash of each store path with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`.
+
+`-e` only matches on the hash, not the derivation name.
+If you pass `-e /nix/store/<hash>-foo`, `nuke-refs` also keeps `/nix/store/<hash>-bar`.
+:::
diff --git a/doc/redirects.json b/doc/redirects.json
index 851bd489bef7..2ebca2298e61 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -128,6 +128,9 @@
   "ex-pkgs-replace-vars-with": [
     "index.html#ex-pkgs-replace-vars-with"
   ],
+  "ex-pkgs-nuke-references": [
+    "index.html#ex-pkgs-nuke-references"
+  ],
   "ex-pnpm-build-hook": [
     "index.html#ex-pnpm-build-hook"
   ],
@@ -367,6 +370,9 @@
   "pkgs-replacevarswith": [
     "index.html#pkgs-replacevarswith"
   ],
+  "pkgs-nukereferences": [
+    "index.html#pkgs-nukereferences"
+  ],
   "part-toolchains": [
     "index.html#part-toolchains"
   ],
diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index af84842aea62..5464a259500d 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -1,7 +1,4 @@
-# The program `nuke-refs' created by this derivation replaces all
-# references to the Nix store in the specified files by a non-existent
-# path (/nix/store/eeee...).  This is useful for getting rid of
-# dependencies that you know are not actually needed at runtime.
+# See https://nixos.org/manual/nixpkgs/unstable/#pkgs-nukereferences
 
 {
   lib,
