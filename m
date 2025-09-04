From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python313Packages.ir-datasets: init at 0.5.11
Date: Thu, 04 Sep 2025 11:11:34 +0000
Message-ID: <440120.patch.ab8952ce7262@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/ab8952ce726226926e01fc331e5925187b0aee69
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ir-datasets/default.nix    | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/ir-datasets/default.nix

diff --git a/pkgs/development/python-modules/ir-datasets/default.nix b/pkgs/development/python-modules/ir-datasets/default.nix
new file mode 100644
index 000000000000..237997c09289
--- /dev/null
+++ b/pkgs/development/python-modules/ir-datasets/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  # Build system
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  # Dependencies
+  beautifulsoup4,
+  ijson,
+  inscriptis,
+  lxml,
+  lz4,
+  numpy,
+  pyarrow,
+  pyyaml,
+  requests,
+  tqdm,
+  trec-car-tools,
+  unlzw3,
+  warc3-wet,
+  warc3-wet-clueweb,
+  zlib-state,
+}:
+buildPythonPackage rec {
+  pname = "ir-datasets";
+  version = "0.5.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "allenai";
+    repo = "ir_datasets";
+    tag = "v${version}";
+    hash = "sha256-9RNTs6WiwmFc7LG2LGZuRxUMLHw2RePELCZx/7IF5cQ=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    ijson
+    inscriptis
+    lxml
+    lz4
+    numpy
+    pyarrow
+    pyyaml
+    requests
+    tqdm
+    trec-car-tools
+    unlzw3
+    warc3-wet
+    warc3-wet-clueweb
+    zlib-state
+  ];
+
+  meta = {
+    description = "Provides a common interface to many IR ranking datasets";
+    homepage = "https://ir-datasets.com/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gurjaka ];
+    mainProgram = "ir_datasets";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfce7f8d6e41..2a37a74ea9af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7229,6 +7229,8 @@ self: super: with self; {
 
   ipyxact = callPackage ../development/python-modules/ipyxact { };
 
+  ir-datasets = callPackage ../development/python-modules/ir-datasets { };
+
   irc = callPackage ../development/python-modules/irc { };
 
   ircrobots = callPackage ../development/python-modules/ircrobots { };
