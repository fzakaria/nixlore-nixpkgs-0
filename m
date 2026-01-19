From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rassumfrassum: init at 0.3.1
Date: Mon, 19 Jan 2026 01:25:11 +0000
Message-ID: <481490.patch.dc53cee89af0@nixpkgs.nixlore.dev>
In-Reply-To: <481490@nixpkgs.nixlore.dev>
References: <481490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481490/commits/dc53cee89af0fad41a98473f4644ace1fe611d27
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rassumfrassum/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ra/rassumfrassum/package.nix

diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
new file mode 100644
index 000000000000..c47f3c31a290
--- /dev/null
+++ b/pkgs/by-name/ra/rassumfrassum/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "rassumfrassum";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joaotavora";
+    repo = "rassumfrassum";
+    rev = "v${version}";
+    hash = "sha256-FFQawil0JRTp3bfBWq8mypkCMiHuxozyblVcTBToTso=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "rassumfrassum"
+  ];
+
+  meta = {
+    description = "LSP multiplexer";
+    homepage = "https://github.com/joaotavora/rassumfrassum";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ feyorsh ];
+    mainProgram = "rassumfrassum";
+  };
+}
