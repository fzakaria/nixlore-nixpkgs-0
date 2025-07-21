From: "Sig Lange" <sig.lange@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sncli: init at 0.4.4
Date: Mon, 21 Jul 2025 19:30:59 +0000
Message-ID: <427228.patch.115bdf54ece5@nixpkgs.nixlore.dev>
In-Reply-To: <427228@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228/commits/115bdf54ece59c7a829172cefc9046aea5917da9
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sncli/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sn/sncli/package.nix

diff --git a/pkgs/by-name/sn/sncli/package.nix b/pkgs/by-name/sn/sncli/package.nix
new file mode 100644
index 000000000000..0b0aa57db670
--- /dev/null
+++ b/pkgs/by-name/sn/sncli/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  ...
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "sncli";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "insanum";
+    repo = "sncli";
+    rev = "0.4.4";
+    hash = "sha256-Ldm8oQdJvZXjD2ZdnkK+HZjMkbDXGkJSkai3iuhNziw";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    urwid
+    requests
+    simperium3
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "simplenote_cli" ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/insanum/sncli";
+    maintainers = with lib.maintainers; [ sigmonsays ];
+    license = lib.licenses.mit;
+    description = "Simplenote CLI";
+    mainProgram = "sncli";
+  };
+}
