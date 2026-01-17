From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.liteiclink: init 2025.12
Date: Sat, 17 Jan 2026 03:05:22 +0000
Message-ID: <480895.patch.e8ddb61473c7@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/e8ddb61473c726271056dda4869998809c0b4e38
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liteiclink/default.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/liteiclink/default.nix

diff --git a/pkgs/development/python-modules/liteiclink/default.nix b/pkgs/development/python-modules/liteiclink/default.nix
new file mode 100644
index 000000000000..46e85e715960
--- /dev/null
+++ b/pkgs/development/python-modules/liteiclink/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  litex,
+}:
+buildPythonPackage rec {
+  pname = "liteiclink";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "liteiclink";
+    tag = version;
+    hash = "sha256-hniCGn4+akpEEFcK84H4pxwX8M+Ku/O7MDK8L670aSs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyyaml
+    litex
+  ];
+
+  meta = {
+    description = "Small footprint and configurable Inter-Chip communication cores";
+    homepage = "https://github.com/enjoy-digital/liteiclink";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
