From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-tree: 0.6.1 -> 0.6.3
Date: Fri, 18 Jul 2025 20:09:23 +0000
Message-ID: <426475.patch.4e91eee2a8f3@nixpkgs.nixlore.dev>
In-Reply-To: <426475@nixpkgs.nixlore.dev>
References: <426475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426475/commits/4e91eee2a8f32335cc04c4c0211b40b96b1083e4
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

selective manual backport of version bump

hand picked new version/hash from haskell package update in
https://github.com/NixOS/nixpkgs/pull/413046
---
 .../replacements-by-name/nix-tree.nix         | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/nix-tree.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/nix-tree.nix b/pkgs/development/haskell-modules/replacements-by-name/nix-tree.nix
new file mode 100644
index 000000000000..95a7676170b3
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/nix-tree.nix
@@ -0,0 +1,76 @@
+{
+  mkDerivation,
+  aeson,
+  async,
+  base,
+  brick,
+  bytestring,
+  clock,
+  containers,
+  directory,
+  dot,
+  filepath,
+  hedgehog,
+  hrfsize,
+  lib,
+  microlens,
+  optparse-applicative,
+  relude,
+  terminal-progress-bar,
+  text,
+  typed-process,
+  unordered-containers,
+  vty,
+}:
+mkDerivation {
+  pname = "nix-tree";
+  version = "0.6.3";
+  sha256 = "06dzf87vckd11yiq2ng6l80rd17p920lajykn1vy2azyhivkp59j";
+  isLibrary = false;
+  isExecutable = true;
+  executableHaskellDepends = [
+    aeson
+    async
+    base
+    brick
+    bytestring
+    clock
+    containers
+    directory
+    dot
+    filepath
+    hrfsize
+    microlens
+    optparse-applicative
+    relude
+    terminal-progress-bar
+    text
+    typed-process
+    unordered-containers
+    vty
+  ];
+  testHaskellDepends = [
+    aeson
+    base
+    brick
+    bytestring
+    clock
+    containers
+    directory
+    dot
+    filepath
+    hedgehog
+    hrfsize
+    microlens
+    optparse-applicative
+    relude
+    text
+    typed-process
+    unordered-containers
+    vty
+  ];
+  description = "Interactively browse a Nix store paths dependencies";
+  license = lib.licenses.bsd3;
+  mainProgram = "nix-tree";
+  maintainers = [ lib.maintainers.utdemir ];
+}
