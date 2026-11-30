From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toothspin: init at 0.7.1
Date: Mon, 30 Nov 2026 19:03:36 +0000
Message-ID: <595730.patch.163c6d8c368b@nixpkgs.nixlore.dev>
In-Reply-To: <595730@nixpkgs.nixlore.dev>
References: <595730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595730/commits/163c6d8c368bfe50af48967fd4a8a232496659ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c4ad70fdc2d5a08ebb02f920ea2ed512dfcb114)
---
 pkgs/by-name/to/toothspin/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/to/toothspin/package.nix

diff --git a/pkgs/by-name/to/toothspin/package.nix b/pkgs/by-name/to/toothspin/package.nix
new file mode 100644
index 000000000000..5d8c869c8eb3
--- /dev/null
+++ b/pkgs/by-name/to/toothspin/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "toothspin";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eknoes";
+    repo = "toothspin";
+    tag = "v${version}";
+    hash = "sha256-NgZFL+EQumvlPy+y7yLnykz5DuxDjcTZrZwMs9HGRuk=";
+  };
+
+  pythonRelaxDeps = [ "aiosendspin" ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    aiomqtt
+    aiosendspin
+    dbus-fast
+  ];
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytest-timeout
+      pytestCheckHook
+    ]
+    ++ aiosendspin.optional-dependencies.server;
+
+  pythonImportsCheck = [ "toothspin" ];
+
+  disabledTestPaths = [
+    # no mDNS in the sandbox
+    "tests/test_server.py"
+  ];
+
+  meta = {
+    description = "Bluetooth audio input for Sendspin and Music Assistant";
+    homepage = "https://github.com/eknoes/toothspin";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.SuperSandro2000 ];
+    mainProgram = "toothspin";
+    platforms = lib.platforms.linux;
+  };
+}
