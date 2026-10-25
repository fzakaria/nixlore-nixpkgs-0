From: =?utf-8?q?=E7=81=AF=E7=81=AF=E7=90=86=E7=90=86?= <76834320+akrine346b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stcgal: init at 1.10
Date: Sun, 25 Oct 2026 08:28:15 +0000
Message-ID: <578677.patch.a862ae5c68dd@nixpkgs.nixlore.dev>
In-Reply-To: <578677@nixpkgs.nixlore.dev>
References: <578677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578677/commits/a862ae5c68dd6a404d813570f5325190977e283d
X-GitHub-Login: akrine346b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stcgal/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/st/stcgal/package.nix

diff --git a/pkgs/by-name/st/stcgal/package.nix b/pkgs/by-name/st/stcgal/package.nix
new file mode 100644
index 000000000000..8bc78df18272
--- /dev/null
+++ b/pkgs/by-name/st/stcgal/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "stcgal";
+  version = "1.10";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "grigorig";
+    repo = "stcgal";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SM2wtpJ1F6sfBwfX+2124fLfTtVNjwa5NqsWrhORGhI=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    pyserial
+    tqdm
+    pyusb
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "stcgal" ];
+
+  meta = {
+    description = "Command line flash programming tool for STC 8051 microcontrollers";
+    homepage = "https://github.com/grigorig/stcgal";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ akrine346b ];
+    mainProgram = "stcgal";
+  };
+})
