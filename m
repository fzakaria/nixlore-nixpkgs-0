From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqawk: init at 0.24.0
Date: Wed, 26 Aug 2026 06:32:52 +0000
Message-ID: <556636.patch.99959143f72b@nixpkgs.nixlore.dev>
In-Reply-To: <556636@nixpkgs.nixlore.dev>
References: <556636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556636/commits/99959143f72bc2596cccda39344730c022ae6db4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqawk/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqawk/package.nix

diff --git a/pkgs/by-name/sq/sqawk/package.nix b/pkgs/by-name/sq/sqawk/package.nix
new file mode 100644
index 000000000000..b66e2123afa1
--- /dev/null
+++ b/pkgs/by-name/sq/sqawk/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tcl,
+  tclPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sqawk";
+  version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "dbohdan";
+    repo = "sqawk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ES7P9m/meudN3RKd3DgFMuaTChyMwus7cKEYxasi/3w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    tcl
+    tcl.tclPackageHook
+  ];
+
+  buildInputs = [
+    tclPackages.tcllib
+  ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    description = "Like awk, but with SQL and table joins";
+    homepage = "https://github.com/dbohdan/sqawk/";
+    license = lib.licenses.mit;
+    mainProgram = "sqawk";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
