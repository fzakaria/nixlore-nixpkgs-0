From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] optimism: migrate to by-name
Date: Wed, 08 Apr 2026 20:36:41 +0000
Message-ID: <508064.patch.22ac73b6310e@nixpkgs.nixlore.dev>
In-Reply-To: <508064@nixpkgs.nixlore.dev>
References: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064/commits/22ac73b6310e53b332d16fb63a6befc2cbf17354
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/optimism/default.nix          | 44 -----------------
 .../blockchains/optimism/geth.nix             | 49 -------------------
 pkgs/by-name/op/optimism/geth.nix             | 49 +++++++++++++++++++
 pkgs/by-name/op/optimism/package.nix          | 44 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 93 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/optimism/default.nix
 delete mode 100644 pkgs/applications/blockchains/optimism/geth.nix
 create mode 100644 pkgs/by-name/op/optimism/geth.nix
 create mode 100644 pkgs/by-name/op/optimism/package.nix

diff --git a/pkgs/applications/blockchains/optimism/default.nix b/pkgs/applications/blockchains/optimism/default.nix
deleted file mode 100644
index a1b7f3ec2d04..000000000000
--- a/pkgs/applications/blockchains/optimism/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  libpcap,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "optimism";
-  version = "1.9.4";
-
-  src = fetchFromGitHub {
-    owner = "ethereum-optimism";
-    repo = "optimism";
-    rev = "op-node/v${finalAttrs.version}";
-    hash = "sha256-pAmstWA6up0CvHEQW5RnDYumdwKP0i6fpz59EYTBsmU=";
-    fetchSubmodules = true;
-  };
-
-  subPackages = [
-    "op-node/cmd"
-    "op-proposer/cmd"
-    "op-batcher/cmd"
-  ];
-
-  vendorHash = "sha256-Sr9OECXbRa4SPe3owMto2EbnAIygeIEmZv73hvA6iww=";
-
-  buildInputs = [
-    libpcap
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Optimism is Ethereum, scaled";
-    homepage = "https://github.com/ethereum-optimism/optimism";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
-    mainProgram = "cmd";
-  };
-})
diff --git a/pkgs/applications/blockchains/optimism/geth.nix b/pkgs/applications/blockchains/optimism/geth.nix
deleted file mode 100644
index 8c6d98e5e21b..000000000000
--- a/pkgs/applications/blockchains/optimism/geth.nix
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
diff --git a/pkgs/by-name/op/optimism/geth.nix b/pkgs/by-name/op/optimism/geth.nix
new file mode 100644
index 000000000000..8c6d98e5e21b
--- /dev/null
+++ b/pkgs/by-name/op/optimism/geth.nix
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
diff --git a/pkgs/by-name/op/optimism/package.nix b/pkgs/by-name/op/optimism/package.nix
new file mode 100644
index 000000000000..a1b7f3ec2d04
--- /dev/null
+++ b/pkgs/by-name/op/optimism/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "optimism";
+  version = "1.9.4";
+
+  src = fetchFromGitHub {
+    owner = "ethereum-optimism";
+    repo = "optimism";
+    rev = "op-node/v${finalAttrs.version}";
+    hash = "sha256-pAmstWA6up0CvHEQW5RnDYumdwKP0i6fpz59EYTBsmU=";
+    fetchSubmodules = true;
+  };
+
+  subPackages = [
+    "op-node/cmd"
+    "op-proposer/cmd"
+    "op-batcher/cmd"
+  ];
+
+  vendorHash = "sha256-Sr9OECXbRa4SPe3owMto2EbnAIygeIEmZv73hvA6iww=";
+
+  buildInputs = [
+    libpcap
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Optimism is Ethereum, scaled";
+    homepage = "https://github.com/ethereum-optimism/optimism";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "cmd";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1148646066e8..63083f67d9f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2875,8 +2875,6 @@ with pkgs;
 
   op-geth = callPackage ../applications/blockchains/optimism/geth.nix { };
 
-  optimism = callPackage ../applications/blockchains/optimism { };
-
   pandoc-acro = python3Packages.callPackage ../tools/misc/pandoc-acro { };
 
   pandoc-imagine = python3Packages.callPackage ../tools/misc/pandoc-imagine { };
