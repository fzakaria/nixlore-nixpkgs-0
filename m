From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greaseweazle: init at 1.22
Date: Mon, 14 Jul 2025 16:10:19 +0000
Message-ID: <425132.patch.dcf49f8e33e0@nixpkgs.nixlore.dev>
In-Reply-To: <425132@nixpkgs.nixlore.dev>
References: <425132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425132/commits/dcf49f8e33e06b088b62cc540d2d5e92b35000e3
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bloxx12 <charlie@charlieroot.dev>
---
 pkgs/by-name/gr/greaseweazle/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gr/greaseweazle/package.nix

diff --git a/pkgs/by-name/gr/greaseweazle/package.nix b/pkgs/by-name/gr/greaseweazle/package.nix
new file mode 100644
index 000000000000..915d5910de06
--- /dev/null
+++ b/pkgs/by-name/gr/greaseweazle/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "greaseweazle";
+  version = "1.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "keirf";
+    repo = "greaseweazle";
+    rev = "v${version}";
+    hash = "sha256-Ki4OvtcFn5DH87OCWY7xN9fRhGxlzS9QIuQCJxPWJco=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    crcmod
+    bitarray
+    pyserial
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "greaseweazle"
+  ];
+
+  meta = {
+    description = "Tools for accessing a floppy drive at the raw flux level";
+    homepage = "https://github.com/keirf/greaseweazle";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "greaseweazle";
+  };
+}
