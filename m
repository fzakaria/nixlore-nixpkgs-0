From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] doc/readme: remove mention of guide/reference and document structure
Date: Fri, 09 Oct 2026 09:16:08 +0000
Message-ID: <572065.patch.c01eb689c035@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/c01eb689c03565975e684063efdfccf29bcea830
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guide/reference separation is confusing, and no longer applicable under the Diátaxis
refactor.

Document structure is also undergoing changes.
---
 doc/README.md | 61 ---------------------------------------------------
 1 file changed, 61 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 929ff575d44e..3bc620a208cd 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -13,9 +13,6 @@ There are renderings for the [rolling release](https://nixos.org/manual/nixpkgs/
 > We are actively restructuring our documentation to be more beginner friendly.
 >
 
-Write **guides** task-first: lead with a working example, then explain in prose.
-Write **reference** as the specification of functions and attributes.
-
 We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with the `:doc` command in `nix repl`, e.g.:
 
 ```
@@ -23,8 +20,6 @@ nix-repl> :l <nixpkgs>
 nix-repl> :doc lib.mapAttrsToList
 ```
 
-See [Document structure](#document-structure) for a structural template.
-
 ## Building and navigating documentation locally
 
 The Nixpkgs manual is rendered by [`nixos-render-docs`](../pkgs/by-name/ni/nixos-render-docs/).
@@ -197,62 +192,6 @@ You, as the writer of documentation, are still in charge of its content.
 
 **For prose style, see the [documentation style guide](./styleguide.md).**
 
-### Document structure
-
-Organize each chapter as guide sections first, then a single `## Reference` section.
-
-A well-structured chapter looks like this:
-
-````markdown
-# Foo {#foo}
-
-`foo` builds Foo projects from a `foo.toml`.
-
-## Package a Foo application {#foo-packaging}
-
-:::{.example #ex-foo-packaging}
-
-# Package the hello app
-
-```nix
-{ foo }:
-buildFooPackage {
-  pname = "hello";
-  version = "1.0";
-}
-```
-
-:::
-
-`buildFooPackage` needs `pname` and `version`.
-Keep explanation short, and place it after the example.
-
-## Reference {#foo-reference}
-
-### `buildFooPackage` {#foo-buildFooPackage}
-
-Builds a Foo application from source.
-
-#### Inputs {#foo-buildFooPackage-inputs}
-
-`pname` (String)
-: The program name.
-
-#### Examples {#foo-buildFooPackage-examples}
-
-See [](#ex-foo-packaging).
-````
-
-Examples live in one place: the guide owns them and the reference links to them.
-
-Guides introduce minimal working examples that are goal-oriented (typical usage).
-
-Reference may introduce additional examples that are unit-oriented. (minimal usage, edge-cases).
-If the guide example is already sufficient, just link to it from the reference.
-
-Follow this structure strictly; to deviate, ping @NixOS/documentation-team.
-
-
 ### One sentence per line
 
 Put each sentence in its own line.
