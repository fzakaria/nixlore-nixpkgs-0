From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neuwld: init at 0.0
Date: Mon, 09 Mar 2026 18:02:28 +0000
Message-ID: <498300.patch.08c82a884f26@nixpkgs.nixlore.dev>
In-Reply-To: <498300@nixpkgs.nixlore.dev>
References: <498300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498300/commits/08c82a884f26810d66edbbed1c306b4409d26edd
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neuwld/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuwld/package.nix

diff --git a/pkgs/by-name/ne/neuwld/package.nix b/pkgs/by-name/ne/neuwld/package.nix
new file mode 100644
index 000000000000..9c7a33be1d6c
--- /dev/null
+++ b/pkgs/by-name/ne/neuwld/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  bmake,
+  pkg-config,
+  wayland-scanner,
+  fontconfig,
+  pixman,
+  freetype,
+  libdrm,
+  wayland,
+  stdenv,
+  fetchFromSourcehut,
+}:
+stdenv.mkDerivation {
+  pname = "neuwld";
+  version = "0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~shrub900";
+    repo = "neuwld";
+    rev = "235b7b62be7d7c9eefa011eac4a5b78ba7390f1c";
+    hash = "sha256-0+rgWrefh19bBEmcqw0Lal1PHkendtCkQ2EIg+LHb74=";
+  };
+
+  nativeBuildInputs = [
+    bmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    fontconfig
+    pixman
+    freetype
+    libdrm
+    wayland
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    description = "Drawing library that targets Wayland";
+    homepage = "https://git.sr.ht/~shrub900/neuwld";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ricardomaps ];
+    platforms = lib.platforms.linux;
+  };
+}
