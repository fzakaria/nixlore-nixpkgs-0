From: "dezash123" <desmondmehta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irsim: init at 9.7.119
Date: Wed, 27 Aug 2025 21:19:36 +0000
Message-ID: <437679.patch.ef8e1526867e@nixpkgs.nixlore.dev>
In-Reply-To: <437679@nixpkgs.nixlore.dev>
References: <437679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437679/commits/ef8e1526867e46551264412536526be97576e064
X-GitHub-Login: dezash123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irsim/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ir/irsim/package.nix

diff --git a/pkgs/by-name/ir/irsim/package.nix b/pkgs/by-name/ir/irsim/package.nix
new file mode 100644
index 000000000000..0571890cfd5f
--- /dev/null
+++ b/pkgs/by-name/ir/irsim/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  git,
+  m4,
+  tcl,
+  tk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "irsim";
+  version = "9.7.119";
+
+  src = fetchFromGitHub {
+    owner = "RTimothyEdwards";
+    repo = "irsim";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-XtmSxZfMknx13KXVo5pHPGIOUWU0x3AH608+6qVYqlQ=";
+  };
+
+  nativeBuildInputs = [
+    git
+  ];
+
+  buildInputs = [
+    m4
+    tcl
+    tk
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tcl=${tcl}"
+    "--with-tk=${tk}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+
+  meta = {
+    description = "VLSI switch-level simulator";
+    homepage = "http://opencircuitdesign.com/irsim/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ dezash ];
+  };
+})
