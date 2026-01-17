From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.liteeth: init 2025.12
Date: Sat, 17 Jan 2026 03:05:23 +0000
Message-ID: <480895.patch.64f464f0acb0@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/64f464f0acb0302586dc960edc866c9b6b8acf53
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liteeth/default.nix        | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/liteeth/default.nix

diff --git a/pkgs/development/python-modules/liteeth/default.nix b/pkgs/development/python-modules/liteeth/default.nix
new file mode 100644
index 000000000000..39746fe8b45b
--- /dev/null
+++ b/pkgs/development/python-modules/liteeth/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  litex,
+  liteiclink,
+}:
+buildPythonPackage rec {
+  pname = "liteeth";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "liteeth";
+    tag = version;
+    hash = "sha256-BMkMvp0LlBelkExVJhJO/3aB53Klkmg6rDe1INgz4vM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyyaml
+    litex
+    liteiclink
+  ];
+
+  meta = {
+    description = "Small footprint and configurable Ethernet core";
+    homepage = "https://github.com/enjoy-digital/liteeth";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
