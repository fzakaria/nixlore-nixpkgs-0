From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partup: init at 3.0.0
Date: Mon, 13 Oct 2025 11:27:49 +0000
Message-ID: <451643.patch.f2f9c23aa8dd@nixpkgs.nixlore.dev>
In-Reply-To: <451643@nixpkgs.nixlore.dev>
References: <451643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451643/commits/f2f9c23aa8dd4056b560618417f1693cad9528ef
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marcel Müller <neikos@neikos.email>
Signed-off-by: Marcel Müller <neikos@neikos.email>
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/pa/partup/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pa/partup/package.nix

diff --git a/pkgs/by-name/pa/partup/package.nix b/pkgs/by-name/pa/partup/package.nix
new file mode 100644
index 000000000000..6e7e58cc9d5a
--- /dev/null
+++ b/pkgs/by-name/pa/partup/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  glib,
+  libyaml,
+  mount,
+  parted,
+  pkg-config,
+  util-linux,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "partup";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "phytec";
+    repo = "partup";
+    tag = "v${version}";
+    hash = "sha256-O5xMZt02lV27+hufjvra5eHd6YjjCebhl0fXvGuDgmc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libyaml
+    mount
+    parted.dev
+    util-linux
+
+  ];
+
+  # because they messed up their source code
+  NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "System initialization program formatting and writing flash devices";
+    homepage = "https://github.com/phytec/partup";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      matthiasbeyer
+      hemera
+    ];
+  };
+}
