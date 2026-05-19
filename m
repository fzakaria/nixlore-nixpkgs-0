From: "zwartemees" <zwartemees@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] accurse: init at 0.1.0-unstable-2025-07-03
Date: Tue, 19 May 2026 12:57:59 +0000
Message-ID: <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
In-Reply-To: <521933@nixpkgs.nixlore.dev>
References: <521933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521933/commits/8943a0798fdc61e40d5d4daa1238a1729d833406
X-GitHub-Login: zwartemees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accurse/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ac/accurse/package.nix

diff --git a/pkgs/by-name/ac/accurse/package.nix b/pkgs/by-name/ac/accurse/package.nix
new file mode 100644
index 000000000000..c482eaff1d78
--- /dev/null
+++ b/pkgs/by-name/ac/accurse/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  librsvg,
+  xcursorgen,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "accurse";
+  version = "0.1.0-unstable-2025-07-03";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ATM-Jahid";
+    repo = "accurse";
+    rev = "0779b0309f1eef3d2aa541ba31390a11ccbeab9b";
+    hash = "sha256-l6IxoH0WgmD1NuOJAe8EIfxTUbuAUnPXWHPB4bpL5Ec=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = [
+    python3Packages.lxml
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      librsvg
+      xcursorgen
+    ])
+  ];
+
+  meta = {
+    description = "Atomsky's cursor package";
+    homepage = "https://github.com/ATM-Jahid/accurse";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "accurse";
+    maintainers = with lib.maintainers; [ zwartemees ];
+    platforms = lib.platforms.unix;
+  };
+}
