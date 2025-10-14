From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] haskellPackages.iserv-proxy: init at 9.3-unstable-2025-06-21
Date: Tue, 14 Oct 2025 11:15:45 +0000
Message-ID: <451928.patch.74313fb22572@nixpkgs.nixlore.dev>
In-Reply-To: <451928@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928/commits/74313fb22572bb5bf3d00b2bf1ce4c1f2461dd00
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/non-hackage-packages.nix  |  2 +
 .../tools/haskell/iserv-proxy/default.nix     | 53 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/iserv-proxy/default.nix

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index e0cd3a7ac2e9..c976743b3b6b 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -41,6 +41,8 @@ self: super:
 
   ghc-settings-edit = self.callPackage ../tools/haskell/ghc-settings-edit { };
 
+  iserv-proxy = self.callPackage ../tools/haskell/iserv-proxy { };
+
   # Upstream won't upload vaultenv to Hackage:
   # https://github.com/channable/vaultenv/issues/1 krank:ignore-line
   vaultenv = self.callPackage ../tools/haskell/vaultenv { };
diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
new file mode 100644
index 000000000000..0c322e50dc18
--- /dev/null
+++ b/pkgs/development/tools/haskell/iserv-proxy/default.nix
@@ -0,0 +1,53 @@
+{
+  mkDerivation,
+  fetchFromGitHub,
+  array,
+  base,
+  binary,
+  bytestring,
+  containers,
+  deepseq,
+  directory,
+  filepath,
+  ghci,
+  lib,
+  network,
+}:
+mkDerivation {
+  pname = "iserv-proxy";
+  version = "9.3-unstable-2025-06-21";
+
+  # https://github.com/stable-haskell/iserv-proxy/pull/1
+  src = fetchFromGitHub {
+    owner = "stable-haskell";
+    repo = "iserv-proxy";
+    rev = "a53c57c9a8d22a66a2f0c4c969e806da03f08c28";
+    hash = "sha256-WaswH0Y+Fmupvv8AkIlQBlUy/IdD3Inx9PDuE+5iRYY=";
+  };
+
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    array
+    base
+    binary
+    bytestring
+    containers
+    deepseq
+    directory
+    filepath
+    ghci
+    network
+  ];
+  executableHaskellDepends = [
+    base
+    binary
+    bytestring
+    directory
+    filepath
+    ghci
+    network
+  ];
+  description = "iserv allows GHC to delegate Template Haskell computations";
+  license = lib.licenses.bsd3;
+}
