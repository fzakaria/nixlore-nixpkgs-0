From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maia2: init at 0.9
Date: Sat, 11 Apr 2026 11:59:03 +0000
Message-ID: <508948.patch.881dd962864c@nixpkgs.nixlore.dev>
In-Reply-To: <508948@nixpkgs.nixlore.dev>
References: <508948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508948/commits/881dd962864c13d239e7bd57ce0c98b108b289ef
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/maia2/default.nix          | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/maia2/default.nix

diff --git a/pkgs/development/python-modules/maia2/default.nix b/pkgs/development/python-modules/maia2/default.nix
new file mode 100644
index 000000000000..7ed029ece34e
--- /dev/null
+++ b/pkgs/development/python-modules/maia2/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  chess,
+  einops,
+  flit-core,
+  gdown,
+  numpy,
+  pandas,
+  pyyaml,
+  pyzstd,
+  requests,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "maia2";
+  version = "0.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-hiU5/xgR0JpvDzq1NEaG8VidSZL6FXcn0xFW26IlHNE=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    chess
+    einops
+    gdown
+    numpy
+    pandas
+    pyyaml
+    pyzstd
+    requests
+    torch
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "maia2" ];
+
+  meta = {
+    description = "Unified model for human-AI alignment in chess";
+    homepage = "https://github.com/CSSLab/maia2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malix ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5485e4e79248..d4ba04372424 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10546,6 +10546,8 @@ self: super: with self; {
 
   mahotas = callPackage ../development/python-modules/mahotas { };
 
+  maia2 = callPackage ../development/python-modules/maia2 { };
+
   maia3 = callPackage ../development/python-modules/maia3 { };
 
   mail-parser = callPackage ../development/python-modules/mail-parser { };
