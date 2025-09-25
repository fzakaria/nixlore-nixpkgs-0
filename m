From: "Pankaj Raghav" <p.raghav@samsung.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drgn: init at v0.0.32
Date: Thu, 25 Sep 2025 19:54:32 +0000
Message-ID: <446138.patch.0a6aac5d568e@nixpkgs.nixlore.dev>
In-Reply-To: <446138@nixpkgs.nixlore.dev>
References: <446138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446138/commits/0a6aac5d568e2b52bde23fe8a3ec98a88cc27881
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drgn/package.nix | 64 ++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/dr/drgn/package.nix

diff --git a/pkgs/by-name/dr/drgn/package.nix b/pkgs/by-name/dr/drgn/package.nix
new file mode 100644
index 000000000000..739ba79aea1b
--- /dev/null
+++ b/pkgs/by-name/dr/drgn/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  pkg-config,
+  elfutils,
+  xz,
+  autoconf,
+  automake,
+  gcc,
+  libtool,
+  gnumake,
+  libkdumpfile,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "drgn";
+  version = "0.0.32";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "osandov";
+    repo = "drgn";
+    tag = "v${version}";
+    hash = "sha256-ge1sDQrjoKYeGRYD6l7qCSxKdTq5uqqLKy9Ghpyq7pQ=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gcc
+    gnumake
+    libtool
+    pkg-config
+  ];
+
+  buildInputs = [
+    elfutils
+    xz
+    libkdumpfile
+  ];
+
+  meta = {
+    description = "Programmable debugger for the Linux kernel";
+    longDescription = ''
+      drgn (pronounced “dragon”) is a debugger with an emphasis on programmability.
+      drgn exposes the types and variables in a program for easy, expressive
+      scripting in Python.
+    '';
+    homepage = "https://github.com/osandov/drgn";
+    changelog = "https://github.com/osandov/drgn/releases/tag/v${version}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ panky ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "drgn";
+  };
+}
