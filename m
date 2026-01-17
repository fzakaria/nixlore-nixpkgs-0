From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.litex-boards: init 2025.12
Date: Sat, 17 Jan 2026 03:05:29 +0000
Message-ID: <480895.patch.db5608a95f73@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/db5608a95f739d16eda4c243200b3feb6b028151
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litex-boards/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/litex-boards/default.nix

diff --git a/pkgs/development/python-modules/litex-boards/default.nix b/pkgs/development/python-modules/litex-boards/default.nix
new file mode 100644
index 000000000000..6ec43eb51410
--- /dev/null
+++ b/pkgs/development/python-modules/litex-boards/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  litedram,
+  liteeth,
+  litepcie,
+  litesdcard,
+  litex,
+  pythondata-cpu-vexriscv_smp,
+}:
+buildPythonPackage rec {
+  pname = "litex-boards";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "litex-boards";
+    tag = version;
+    hash = "sha256-7ffLnBuc5nds/IB3mGjIhetwQjibjOB53w8BG6e+5+s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    litex
+    litedram
+    liteeth
+    litepcie
+    litesdcard
+    pythondata-cpu-vexriscv_smp
+  ];
+
+  meta = {
+    description = "LiteX boards files";
+    homepage = "https://github.com/litex-hub/litex-boards";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0bf4a028dda..e71406956105 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8834,6 +8834,8 @@ self: super: with self; {
 
   litex = callPackage ../development/python-modules/litex { };
 
+  litex-boards = callPackage ../development/python-modules/litex-boards { };
+
   littleutils = callPackage ../development/python-modules/littleutils { };
 
   livekit-api = callPackage ../development/python-modules/livekit-api { };
