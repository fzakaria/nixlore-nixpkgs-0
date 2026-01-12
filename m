From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mintotp: init at 0.3.0
Date: Mon, 12 Jan 2026 12:47:55 +0000
Message-ID: <479332.patch.1f271d79759d@nixpkgs.nixlore.dev>
In-Reply-To: <479332@nixpkgs.nixlore.dev>
References: <479332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479332/commits/1f271d79759d9ce6210ec24deb9e2805f96ab2e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7de6f1015fceefe2cbd1b9775ed977191df3d26)
---
 pkgs/by-name/mi/mintotp/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/mi/mintotp/package.nix

diff --git a/pkgs/by-name/mi/mintotp/package.nix b/pkgs/by-name/mi/mintotp/package.nix
new file mode 100644
index 000000000000..4faf3a6f2540
--- /dev/null
+++ b/pkgs/by-name/mi/mintotp/package.nix
@@ -0,0 +1,26 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "mintotp";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0PTbXts4p0gRIBdqUm6MKVObnoBYHdLcwYEVV9d8+tU=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  meta = {
+    description = "Minimal TOTP generator";
+    homepage = "https://github.com/susam/mintotp";
+    changelog = "https://github.com/susam/mintotp/raw/${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    mainProgram = "mintotp";
+    maintainers = with lib.maintainers; [ provokateurin ];
+  };
+}
