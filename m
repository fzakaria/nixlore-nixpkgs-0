From: "Haroun Meghaichi" <haroun.meghaichi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtexprintf: init at 1.31
Date: Sat, 08 Aug 2026 18:30:11 +0000
Message-ID: <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
In-Reply-To: <550552@nixpkgs.nixlore.dev>
References: <550552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550552/commits/fab224be86a53abffa6ae368364eb61f03f94c4b
X-GitHub-Login: HMegh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtexprintf/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libtexprintf/package.nix

diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
new file mode 100644
index 000000000000..35782197e43b
--- /dev/null
+++ b/pkgs/by-name/li/libtexprintf/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  autoreconfHook,
+  fetchFromGitHub,
+  gitUpdater,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "libtexprintf";
+  version = "1.31";
+
+  src = fetchFromGitHub {
+    owner = "bartp5";
+    repo = "libtexprintf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-OXDcohfSfik0H1MpoznN267OVTYkW75N+TIF6lRRvZ0=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    homepage = "https://github.com/bartp5/libtexprintf";
+    description = "Printf-style formatted output routines with TeX-like syntax support";
+    longDescription = ''
+      libtexprintf provides tools to pretty-print math in mono-space fonts
+      using TeX-like syntax, producing UTF-8 encoded output. It includes the
+      utftex command-line program and a C library that applications can link
+      against for printf-style formatted math output. Inspired by asciiTeX,
+      it supports substantially more TeX syntax via extensive Unicode tables
+      mapping LaTeX commands to Unicode symbols.
+    '';
+    changelog = "https://github.com/bartp5/libtexprintf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "utftex";
+    platforms = lib.platforms.unix;
+  };
+})
