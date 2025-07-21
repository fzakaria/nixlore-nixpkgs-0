From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contact: init at 1.3.16
Date: Mon, 21 Jul 2025 03:35:04 +0000
Message-ID: <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
In-Reply-To: <427048@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048/commits/a271356a4a7bcace91927e7e9744d3f24d5c2297
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contact/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/co/contact/package.nix

diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
new file mode 100644
index 000000000000..d890ea29b039
--- /dev/null
+++ b/pkgs/by-name/co/contact/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "contact";
+  version = "1.3.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pdxlocations";
+    repo = "contact";
+    tag = version;
+    hash = "sha256-buT3c8mcDgzUF9FP/nkvSijaqnyQgD87vQGU73qn3K4=";
+  };
+
+  dependencies = [ python3Packages.meshtastic ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  meta = {
+    homepage = "https://github.com/pdxlocations/contact";
+    changelog = "https://github.com/pdxlocations/contact/releases/tag/${src.tag}";
+    description = "Console UI for Meshtastic";
+    mainProgram = "contact";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      sarcasticadmin
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
