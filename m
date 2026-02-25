From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hooky: init at 1.0.3
Date: Wed, 25 Feb 2026 04:04:57 +0000
Message-ID: <493902.patch.022eb3f52f6a@nixpkgs.nixlore.dev>
In-Reply-To: <493902@nixpkgs.nixlore.dev>
References: <493902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493902/commits/022eb3f52f6a2e5c71c8ce72b43d94c67098db9a
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ho/hooky/package.nix

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
new file mode 100644
index 000000000000..04ba4fb69eb5
--- /dev/null
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  haskell,
+  fetchFromGitHub,
+}:
+
+let
+  # Remove when haskellPackages is on GHC 9.12
+  haskellPackages = haskell.packages.ghc912;
+in
+
+haskellPackages.mkDerivation {
+  pname = "hooky";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "brandonchinn178";
+    repo = "hooky";
+    rev = "5ce665f376bc80948f45764bf3f2e0d590245938";
+    hash = "sha256-w4sWD5dZTNKwrYhrJw9RcwGoeNxpJnm/6RRqYjiIiBg=";
+  };
+
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = with haskellPackages; [
+    base
+    ansi-terminal
+    bytestring
+    concurrent-output
+    containers
+    directory
+    filepath
+    kdl-hs
+    process
+    scientific
+    text
+    time
+    unliftio
+  ];
+  executableHaskellDepends = with haskellPackages; [
+    base
+    containers
+    directory
+    filepath
+    optparse-applicative
+    process
+    text
+    unliftio
+  ];
+  testHaskellDepends = with haskellPackages; [
+    base
+    directory
+    filepath
+    process
+    skeletest
+    temporary
+    text
+    unliftio
+  ];
+  doCheck = false;
+
+  homepage = "https://github.com/brandonchinn178/hooky";
+  description = "A minimal git hooks manager.";
+  maintainers = with lib.maintainers; [ brandonchinn178 ];
+  license = lib.licenses.bsd3;
+  mainProgram = "hooky";
+}
