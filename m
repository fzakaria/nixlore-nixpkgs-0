From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-zip: init at 0.7.2
Date: Wed, 17 Dec 2025 22:17:29 +0000
Message-ID: <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
In-Reply-To: <471827@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827/commits/b00b1bbc69001d201c89961ee2844860adf111de
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-zip/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuse-zip/package.nix

diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
new file mode 100644
index 000000000000..fe810a74d598
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-zip/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromBitbucket,
+  pkg-config,
+  fuse,
+  libzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fuse-zip";
+  version = "0.7.2";
+
+  src = fetchFromBitbucket {
+    owner = "agalanin";
+    repo = "fuse-zip";
+    tag = finalAttrs.version;
+    hash = "sha256-o1OEOAmo0r/qUyKTgpvJe2XDWgpvash2+oyqdiEq2a8=";
+  };
+
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse
+    libzip
+  ];
+
+  makeFlags = [
+    "prefix=$(out)"
+  ];
+
+  buildFlags = [
+    "release"
+  ];
+
+  # Missing TCL libraries and TCL libraries that are in Nixpkgs that need additional configuration.
+  doCheck = false;
+
+  meta = {
+    homepage = "https://bitbucket.org/agalanin/fuse-zip";
+    changelog = "https://bitbucket.org/agalanin/fuse-zip/src/${finalAttrs.version}/changelog";
+    description = "FUSE filesystem for mounting ZIP archives with write support";
+    mainProgram = "fuse-zip";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.RossSmyth ];
+    platforms = lib.platforms.linux;
+  };
+})
