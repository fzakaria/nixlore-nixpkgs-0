From: "Skylar Hill" <stellarskylark@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rrc-tui: Init at 0.1.0-unstable-2026-01-17
Date: Sun, 10 May 2026 20:08:49 +0000
Message-ID: <518831.patch.c9530c2a8c33@nixpkgs.nixlore.dev>
In-Reply-To: <518831@nixpkgs.nixlore.dev>
References: <518831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518831/commits/c9530c2a8c33354a76cebc0d88afb5f1d4d1055d
X-GitHub-Login: stellarskylark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rr/rrc-tui/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/rr/rrc-tui/package.nix

diff --git a/pkgs/by-name/rr/rrc-tui/package.nix b/pkgs/by-name/rr/rrc-tui/package.nix
new file mode 100644
index 000000000000..819623b9fbdd
--- /dev/null
+++ b/pkgs/by-name/rr/rrc-tui/package.nix
@@ -0,0 +1,42 @@
+{ lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "rrc-tui";
+  version = "0.1.0-unstable-2026-01-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kc1awv";
+    repo = "rrc-tui";
+    rev = "c3edb67479133e23fe5d72d1de56c734be0d120f";
+    hash = "sha256-qVL/XqxUdabaQZGOKpTfETmTUC7tcTdXWht//bcecHI=";
+  };
+
+  dependencies = [
+    rns
+    textual
+    cbor2
+  ];
+
+  buildInputs = [
+    setuptools
+  ];
+
+  outputs = [ "out" ];
+
+  meta = {
+    homepage = "https://github.com/kc1awv/rrc-tui";
+    description = "A Text User Interface (TUI) client for RRC (Reticulum Relay Chat)";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      stellarskylark
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "rrc-tui";
+  };
+
+}
