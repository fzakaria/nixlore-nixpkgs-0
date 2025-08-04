From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rns-page-node: init at 1.1.0
Date: Mon, 04 Aug 2025 16:51:39 +0000
Message-ID: <430984.patch.bcdcc3a8427e@nixpkgs.nixlore.dev>
In-Reply-To: <430984@nixpkgs.nixlore.dev>
References: <430984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430984/commits/bcdcc3a8427e1d3abe04fb5f162dbd489ad9fe3c
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-page-node/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/rn/rns-page-node/package.nix

diff --git a/pkgs/by-name/rn/rns-page-node/package.nix b/pkgs/by-name/rn/rns-page-node/package.nix
new file mode 100644
index 000000000000..99e101b8144b
--- /dev/null
+++ b/pkgs/by-name/rn/rns-page-node/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "rns-page-node";
+  version = "1.1.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Sudo-Ivan";
+    repo = "rns-page-node";
+    tag = "v${version}";
+    hash = "sha256-Bgy3DWsixMQlEOGuZIT1y+U8Uu9V8/yJnFObuMZJ8a0=";
+  };
+
+  doCheck = true;
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools-scm
+    poetry-core
+  ];
+
+  dependencies = with python3.pkgs; [ rns ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Sudo-Ivan/rns-page-node";
+    changelog = "https://github.com/Sudo-Ivan/rns-page-node/releases/tag/${src.tag}";
+    description = "Program to serve pages and files over the Reticulum network";
+    mainProgram = "rns-page-node";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ qbit ];
+  };
+}
