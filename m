From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdk-ciel: init at 2.3.1
Date: Fri, 12 Dec 2025 14:46:33 +0000
Message-ID: <470163.patch.867433dc45aa@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163/commits/867433dc45aac20124dc647e704813a1135aebad
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdk-ciel/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdk-ciel/package.nix

diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
new file mode 100644
index 000000000000..648d3c10b556
--- /dev/null
+++ b/pkgs/by-name/pd/pdk-ciel/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ciel";
+  version = "2.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fossi-foundation";
+    repo = "ciel";
+    tag = version;
+    hash = "sha256-/B4s0X+/2rTkR81zK5fwFKmMAgfFYH2n/6etH7WYyik=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    pyyaml
+    click
+    httpx
+    pcpp
+    rich
+    zstandard
+  ];
+
+  meta = {
+    description = "Tool for managing Process Design Kits (PDKs) for ASIC and FPGA flows";
+    homepage = "https://github.com/fossi-foundation/ciel";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gonsolo ];
+    mainProgram = "ciel";
+  };
+}
