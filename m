From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Tue, 24 Nov 2026 05:42:09 +0000
Message-ID: <565820.c7123193804@nixpkgs.nixlore.dev>
In-Reply-To: <565820@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#issuecomment-7123193804
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I'm taking my time to respond as well. ^^

Thanks for the suggestions! I applied them partially but decided to squash the PR so you could merge it right away if you think it's good. Here's the diff I introduced since your last review:
```diff
diff --git (-)/flake.nix (+)/flake.nix
index 5b89915e..e489cdd4 100644
--- (-)/flake.nix
+++ (+)/flake.nix
@@ -207,22 +207,21 @@

         The "legacy" in `legacyPackages` means that the packages exposed
         through this attribute are "original" packages, rather than "old"
-        packages. In fact, `legacyPackages` is an alternative to the `packages`
-        output attribute of `flake.nix` files with added special handling (See
+        packages. `legacyPackages` is an alternative to the standard `packages`
+        output attribute of flakes, which allows for special handling (See
         <https://github.com/NixOS/nix/blob/8fd18d36f67c7b23013dc1115019103423784fba/src/nix/flake.cc#L1393-L1429>).

         It exists for the following reasons:

-        1. The tree structure of the nixpkgs repository (e.g. in
-          `rustPackages.*` or `pkgsCross.*`) requires strict separation from
-           the flakes `output.packages` attribute. The children of the
-           `outputs.packages` flake attribute must follow the schema of
-           `packages.<system>.<name>`. The `<name>` portion allows no further
-           nesting, so tree structures would require flattening. The
-           `outputs.legacyPackages` attribute imposes no such restrictions. See
-           also <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.
+        1. The `outputs.packages` flake attribute must follow the
+           `packages.<system>.<name>` schema. By contrast, the nixpkgs
+           repository follows a tree structure (e.g. in `rustPackages.*` or
+           `pkgsCross.*`). Since the `<name>` portion of `packages` allows
+           no further nesting, tree structures would require flattening. The
+           `outputs.legacyPackages` attribute avoids this restriction. See also
+           <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.
         2. In addition, the tree structure of nixpkgs slows down evaluation.
-           That is because for each attribute in the tree, it is necessary to
+           This is because for each attribute in the tree, it is necessary to
            check whether the attribute value is a package or a package set that
            needs further evaluation. Evaluating the attribute values tends to
            require a significant amount of computation, even considering lazy
```
