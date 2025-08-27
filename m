From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.packagesFromDirectoryRecursive: test nested scopes override
Date: Wed, 27 Aug 2025 07:20:53 +0000
Message-ID: <437426.patch.1c4b21375df3@nixpkgs.nixlore.dev>
In-Reply-To: <437426@nixpkgs.nixlore.dev>
References: <437426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437426/commits/1c4b21375df3ecfee7e8e4c62f0c69315d7f055b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 lib/tests/misc.nix                                       | 9 +++++----
 .../scope/my-namespace/b/package.nix                     | 1 +
 .../scope/my-namespace/f/package.nix                     | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/b/package.nix

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d3d7bf42ae65..5c0306500518 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4374,17 +4374,18 @@ runTests {
             inherit (emptyScope) callPackage newScope;
             directory = ./packages-from-directory/scope;
           });
-      expected = lib.recurseIntoAttrs {
+      expected = recurseIntoAttrs {
         a = "a";
         b = "b";
         # Note: Other files/directories in `./test-data/c/` are ignored and can be
         # used by `package.nix`.
         c = "c";
-        my-namespace = lib.recurseIntoAttrs {
+        my-namespace = recurseIntoAttrs {
+          b = "b-from-my-namespace";
           d = "d";
           e = "e";
-          f = "f";
-          my-sub-namespace = lib.recurseIntoAttrs {
+          f = "b-from-my-namespace"; # Ensure 'my-namespace.b' is used here, not the top-level 'b'.
+          my-sub-namespace = recurseIntoAttrs {
             g = "g";
             h = "h";
           };
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/b/package.nix b/lib/tests/packages-from-directory/scope/my-namespace/b/package.nix
new file mode 100644
index 000000000000..6bae5e17e2f2
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/b/package.nix
@@ -0,0 +1 @@
+{ }: "b-from-my-namespace"
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix b/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
index d58cfe01d606..555d25c09995 100644
--- a/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
+++ b/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
@@ -1 +1 @@
-{ }: "f"
+{ b }: b
