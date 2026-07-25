From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shell: pin a Nixpkgs that supports x86_64-darwin
Date: Sat, 25 Jul 2026 01:47:49 +0000
Message-ID: <545461.patch.ce51e604be8b@nixpkgs.nixlore.dev>
In-Reply-To: <545461@nixpkgs.nixlore.dev>
References: <545461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545461/commits/ce51e604be8b521a36661d28810d72e78f4a72fe
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When instantiating a dev-shell for x86_64-darwin, we cannot use 26.11's
pinned revision. Instead, we must use a revision that still supports
x86_64-darwin.

Print a warning when we need to use that revision, because it is likely
there will be subtle formatting & linting differences vs CI.

(cherry picked from commit f86bce24974ec79a2d5e2c3668bde6475baf36cd)
---
 ci/pinned.json | 13 +++++++++++++
 flake.nix      |  3 ++-
 shell.nix      | 42 +++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 56 insertions(+), 2 deletions(-)

diff --git a/ci/pinned.json b/ci/pinned.json
index 0b3d817d1b06..f792ab291c44 100644
--- a/ci/pinned.json
+++ b/ci/pinned.json
@@ -12,6 +12,19 @@
       "revision": "6edbf1a6a03e75886a6609c088801a0856449e88",
       "url": "https://github.com/NixOS/nixpkgs/archive/6edbf1a6a03e75886a6609c088801a0856449e88.tar.gz",
       "hash": "sha256-0lkauQbtrljJqwtzTCILPAiHAJyMvn6XDo264moDv30="
+    },
+    "nixpkgs-26.05-darwin": {
+      "type": "Git",
+      "repository": {
+        "type": "GitHub",
+        "owner": "NixOS",
+        "repo": "nixpkgs"
+      },
+      "branch": "nixpkgs-26.05-darwin",
+      "submodules": false,
+      "revision": "51fe96f9107566e6b8eeb7fc4ba696c01e548b04",
+      "url": "https://github.com/NixOS/nixpkgs/archive/51fe96f9107566e6b8eeb7fc4ba696c01e548b04.tar.gz",
+      "hash": "sha256-yj0LPLnsmYoLmA3FGANjeTEwej0/DHjZBXWnDQDUuIs="
     }
   },
   "version": 8
diff --git a/flake.nix b/flake.nix
index b8e348845bc8..6cd80a6d721a 100644
--- a/flake.nix
+++ b/flake.nix
@@ -199,7 +199,8 @@
         && system != "riscv64-linux"
         # Exclude x86_64-freebsd because "Package ‘go-1.22.12-freebsd-amd64-bootstrap’ in /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/development/compilers/go/binary.nix:50 is not available on the requested hostPlatform"
         && system != "x86_64-freebsd"
-      ) (forAllSystems (system: (import ./ci { inherit system; }).fmt.pkg));
+        # TODO: revert to importing fmt.pkg directly from ./ci when support for 26.05 ends
+      ) (forAllSystems (system: (import ./shell.nix { inherit system; }).formatter));
 
       /**
         A nested structure of [packages](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) and other values.
diff --git a/shell.nix b/shell.nix
index b68b120a2529..81ef55a637f3 100644
--- a/shell.nix
+++ b/shell.nix
@@ -16,7 +16,44 @@
   nixpkgs ? null,
 }:
 let
-  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt;
+  version = builtins.readFile ./.version;
+
+  # On 26.05 we need a CI-pinned Nixpkgs revision that supports x86_64-darwin.
+  # TODO: remove after 26.05 support ends.
+  nixpkgs' =
+    if nixpkgs == null && system == "x86_64-darwin" && version == "26.05" then
+      let
+        pinned = (builtins.fromJSON (builtins.readFile ./ci/pinned.json)).pins;
+        warn = builtins.warn or (import ./lib).warn;
+
+        inherit (pinned."nixpkgs-26.05-darwin")
+          url
+          hash
+          revision
+          branch
+          ;
+
+        withWarning = warn (toString [
+          "The currently pinned Nixpkgs (${pinned.nixpkgs.revision}) does not support ${system},"
+          "using revision (${revision}) from ${branch}."
+          "You may experience some differences to CI."
+        ]);
+      in
+      withWarning fetchTarball {
+        inherit url;
+        sha256 = hash;
+      }
+    else
+      nixpkgs;
+
+  inherit
+    (import ./ci {
+      inherit system;
+      nixpkgs = nixpkgs';
+    })
+    pkgs
+    fmt
+    ;
 
   # For `nix-shell -A hello`
   curPkgs = removeAttrs (import ./. { inherit system; }) [
@@ -39,3 +76,6 @@ curPkgs
     fmt.pkg
   ];
 }
+// {
+  formatter = fmt.pkg;
+}
