From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/60] haskellPackages.iserv-proxy: init at 9.3-unstable-2025-10-30
Date: Thu, 25 Dec 2025 18:57:20 +0000
Message-ID: <474176.patch.2c39ee5c0c45@nixpkgs.nixlore.dev>
In-Reply-To: <474176@nixpkgs.nixlore.dev>
References: <474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474176/commits/2c39ee5c0c45440233a874cdd0ea0b5299de1c36
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  4 ++
 .../haskell-modules/non-hackage-packages.nix  |  2 +
 .../tools/haskell/iserv-proxy/default.nix     | 53 +++++++++++++++++++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/iserv-proxy/default.nix

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4acb2da3c061..af7165a8ba03 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -257,6 +257,10 @@ with haskellLib;
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
 
+  # network < 3.2.8
+  # bound only required when running under WINE: https://github.com/haskell/network/issues/604
+  iserv-proxy = doJailbreak super.iserv-proxy;
+
   # Test ldap server test/ldap.js is missing from sdist
   # https://github.com/supki/ldap-client/issues/18
   ldap-client-og = dontCheck super.ldap-client-og;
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
index 000000000000..63e312bfe3a5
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
+  version = "9.3-unstable-2025-10-30";
+
+  # https://github.com/stable-haskell/iserv-proxy/pull/1
+  src = fetchFromGitHub {
+    owner = "stable-haskell";
+    repo = "iserv-proxy";
+    rev = "bbee090fc67bb5cc6ad4508fa5def560b7672591";
+    hash = "sha256-2aCGboNCF602huvmbyTcfhe6s+D4/n/NlOefd0c0SC0=";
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
