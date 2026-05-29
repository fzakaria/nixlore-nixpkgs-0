From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fido2-hid-bridge: init at 0.1.0-unstable-2026-06-29
Date: Fri, 29 May 2026 01:09:22 +0000
Message-ID: <525407.patch.8e429f75cc5c@nixpkgs.nixlore.dev>
In-Reply-To: <525407@nixpkgs.nixlore.dev>
References: <525407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525407/commits/8e429f75cc5cdb858580fcbdea58a7d4a7785e9d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-hid-bridge/package.nix | 51 ++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/fi/fido2-hid-bridge/package.nix

diff --git a/pkgs/by-name/fi/fido2-hid-bridge/package.nix b/pkgs/by-name/fi/fido2-hid-bridge/package.nix
new file mode 100644
index 000000000000..c1b2c645e7dc
--- /dev/null
+++ b/pkgs/by-name/fi/fido2-hid-bridge/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "fido2-hid-bridge";
+  version = "0.1.0-unstable-2026-06-29";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BryanJacobs";
+    repo = "fido2-hid-bridge";
+    rev = "1f3cad668a37105ea7db484f2f15af88617fa5a7";
+    hash = "sha256-DWxnMhGEfH/hDriFKZB3j4tImPUvKq2npG1ulf/Q2wo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  build-system = with python3Packages; [ poetry-core ];
+  dependencies =
+    with python3Packages;
+    (
+      [
+        uhid
+        fido2
+        pyscard
+      ]
+      ++ fido2.optional-dependencies.pcsc
+    );
+
+  doCheck = false;
+
+  dontCheckRuntimeDeps = true; # pyinstaller version is out of date
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "HID to PC/SC bridge allowing browsers to use FIDO2 smartcards";
+    homepage = "https://github.com/BryanJacobs/fido2-hid-bridge";
+    license = lib.licenses.mit;
+    mainProgram = "fido2-hid-bridge";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
