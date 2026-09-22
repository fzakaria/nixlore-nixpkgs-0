From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/flake.nix: Rewrite the description of 'legacyPackages'
Date: Tue, 22 Sep 2026 11:34:52 +0000
Message-ID: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
In-Reply-To: <565820@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820/commits/dc2eef0b0d347a87cac58cdeec1efbd9d5c712e6
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of the `legacyPackages` attribute in the default
`flake.nix` file is hard to read for people not intimately familiar with
the `nix` CLI working principles. Rephrase the docs and provide external
sources for curious readers to understand why this exists at all.
---
 flake.nix | 39 +++++++++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/flake.nix b/flake.nix
index 5c5d89f241ad..e489cdd4a805 100644
--- a/flake.nix
+++ b/flake.nix
@@ -205,21 +205,32 @@
       /**
         A nested structure of [packages](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) and other values.
 
-        The "legacy" in `legacyPackages` doesn't imply that the packages exposed
-        through this attribute are "legacy" packages. Instead, `legacyPackages`
-        is used here as a substitute attribute name for `packages`. The problem
-        with `packages` is that it makes operations like `nix flake show
-        nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
-        needs to evaluate. But when the Nix CLI sees a `legacyPackages`
-        attribute it displays `omitted` instead of evaluating all packages,
-        which keeps `nix flake show` on Nixpkgs reasonably fast, though less
-        information rich.
+        The "legacy" in `legacyPackages` means that the packages exposed
+        through this attribute are "original" packages, rather than "old"
+        packages. `legacyPackages` is an alternative to the standard `packages`
+        output attribute of flakes, which allows for special handling (See
+        <https://github.com/NixOS/nix/blob/8fd18d36f67c7b23013dc1115019103423784fba/src/nix/flake.cc#L1393-L1429>).
 
-        The reason why finding the tree structure of `legacyPackages` is slow,
-        is that for each attribute in the tree, it is necessary to check whether
-        the attribute value is a package or a package set that needs further
-        evaluation. Evaluating the attribute value tends to require a significant
-        amount of computation, even considering lazy evaluation.
+        It exists for the following reasons:
+
+        1. The `outputs.packages` flake attribute must follow the
+           `packages.<system>.<name>` schema. By contrast, the nixpkgs
+           repository follows a tree structure (e.g. in `rustPackages.*` or
+           `pkgsCross.*`). Since the `<name>` portion of `packages` allows
+           no further nesting, tree structures would require flattening. The
+           `outputs.legacyPackages` attribute avoids this restriction. See also
+           <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.
+        2. In addition, the tree structure of nixpkgs slows down evaluation.
+           This is because for each attribute in the tree, it is necessary to
+           check whether the attribute value is a package or a package set that
+           needs further evaluation. Evaluating the attribute values tends to
+           require a significant amount of computation, even considering lazy
+           evaluation.
+        3. When calling `nix flake show nixpkgs`, the flakes `outputs.*`
+           attributes are fully evaluated. `outputs.legacyPackages` is omitted
+           in the output and not evaluated unless the special `--legacy` CLI
+           flag is provided. This keeps the nix CLI from stalling while still
+           allowing package introspection if desired.
       */
       legacyPackages =
         let
