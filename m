From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazing-qr: init at 0-unstable-2021-05-07
Date: Thu, 08 Jan 2026 00:29:39 +0000
Message-ID: <477914.patch.2ed8bee12a61@nixpkgs.nixlore.dev>
In-Reply-To: <477914@nixpkgs.nixlore.dev>
References: <477914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477914/commits/2ed8bee12a6122cd5319404919d355bd325a653f
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazing-qr/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/am/amazing-qr/package.nix

diff --git a/pkgs/by-name/am/amazing-qr/package.nix b/pkgs/by-name/am/amazing-qr/package.nix
new file mode 100644
index 000000000000..a771ddb1cd0a
--- /dev/null
+++ b/pkgs/by-name/am/amazing-qr/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "amazing-qr";
+  version = "0-unstable-2021-05-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "x-hw";
+    repo = "amazing-qr";
+    rev = "a773916dcf5bed8fdcd9c492dd552d4044ff568f";
+    hash = "sha256-KNGXedVharD/vsAebe9qeG4yFZwZyF77LjPy/LgUF3Y=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    imageio
+    numpy
+    pillow
+  ];
+
+  meta = {
+    description = "QR code generator";
+    mainProgram = "amzqr";
+    maintainers = with lib.maintainers; [ nicknb ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+  };
+}
