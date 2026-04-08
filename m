From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] op-geth: migrate to by-name
Date: Wed, 08 Apr 2026 20:36:42 +0000
Message-ID: <508064.patch.4249093a7685@nixpkgs.nixlore.dev>
In-Reply-To: <508064@nixpkgs.nixlore.dev>
References: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064/commits/4249093a768589b0bf68765998b655c7c6e0cd96
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/op-geth/package.nix | 49 +++++++++++++++++++++++++++++
 pkgs/by-name/op/optimism/geth.nix   | 49 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/op/op-geth/package.nix
 delete mode 100644 pkgs/by-name/op/optimism/geth.nix

diff --git a/pkgs/by-name/op/op-geth/package.nix b/pkgs/by-name/op/op-geth/package.nix
new file mode 100644
index 000000000000..8c6d98e5e21b
--- /dev/null
+++ b/pkgs/by-name/op/op-geth/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "op-geth";
+  version = "1.101305.3";
+
+  src = fetchFromGitHub {
+    owner = "ethereum-optimism";
+    repo = "op-geth";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AKVwwvt77FZlm7089EeayYVRYLo7c3v6LFVpsQN68Zk=";
+    fetchSubmodules = true;
+  };
+
+  subPackages = [
+    "cmd/abidump"
+    "cmd/abigen"
+    "cmd/bootnode"
+    "cmd/clef"
+    "cmd/devp2p"
+    "cmd/ethkey"
+    "cmd/evm"
+    "cmd/faucet"
+    "cmd/geth"
+    "cmd/p2psim"
+    "cmd/rlpdump"
+    "cmd/utils"
+  ];
+
+  vendorHash = "sha256-pcIydpKWZt3vwShwzGlPKGq+disdxYFOB8gxHou3mVU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
+    broken = true;
+    description = "";
+    homepage = "https://github.com/ethereum-optimism/op-geth";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+})
diff --git a/pkgs/by-name/op/optimism/geth.nix b/pkgs/by-name/op/optimism/geth.nix
deleted file mode 100644
index 8c6d98e5e21b..000000000000
--- a/pkgs/by-name/op/optimism/geth.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "op-geth";
-  version = "1.101305.3";
-
-  src = fetchFromGitHub {
-    owner = "ethereum-optimism";
-    repo = "op-geth";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-AKVwwvt77FZlm7089EeayYVRYLo7c3v6LFVpsQN68Zk=";
-    fetchSubmodules = true;
-  };
-
-  subPackages = [
-    "cmd/abidump"
-    "cmd/abigen"
-    "cmd/bootnode"
-    "cmd/clef"
-    "cmd/devp2p"
-    "cmd/ethkey"
-    "cmd/evm"
-    "cmd/faucet"
-    "cmd/geth"
-    "cmd/p2psim"
-    "cmd/rlpdump"
-    "cmd/utils"
-  ];
-
-  vendorHash = "sha256-pcIydpKWZt3vwShwzGlPKGq+disdxYFOB8gxHou3mVU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
-    description = "";
-    homepage = "https://github.com/ethereum-optimism/op-geth";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ happysalada ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63083f67d9f2..4088abd89bfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2873,8 +2873,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  op-geth = callPackage ../applications/blockchains/optimism/geth.nix { };
-
   pandoc-acro = python3Packages.callPackage ../tools/misc/pandoc-acro { };
 
   pandoc-imagine = python3Packages.callPackage ../tools/misc/pandoc-imagine { };
