From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rarezip: init at 0-unstable-2023-09-05
Date: Sun, 25 Jan 2026 17:16:10 +0000
Message-ID: <483692.patch.996dbf7db303@nixpkgs.nixlore.dev>
In-Reply-To: <483692@nixpkgs.nixlore.dev>
References: <483692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483692/commits/996dbf7db3031a94900bd43ab71dba3e1e18ff52
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rarezip/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ra/rarezip/package.nix

diff --git a/pkgs/by-name/ra/rarezip/package.nix b/pkgs/by-name/ra/rarezip/package.nix
new file mode 100644
index 000000000000..83f780a9a831
--- /dev/null
+++ b/pkgs/by-name/ra/rarezip/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rarezip";
+  version = "0-unstable-2023-09-05";
+
+  src = fetchFromGitHub {
+    owner = "MittenzHugg";
+    repo = "rarezip";
+    rev = "2c4ba146c1b2fec851d3db8cf455c6af090bc544";
+    hash = "sha256-t4/DgDeUOZAiX3yc2FUrm5mCRIgX0THFVBFSEYOSAhI=";
+  };
+
+  buildPhase = ''
+    substituteInPlace gzip/zip.c \
+      --replace-fail "size_t bufs_init();" ""
+
+    mkdir c
+    make c
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp c/librarezip.a $out/lib
+  '';
+
+  meta = {
+    description = "Library version gzip v1.2.4 with foreign function interfaces to multiple languages";
+    homepage = "https://github.com/MittenzHugg/rarezip";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ qubitnano ];
+    platforms = lib.platforms.all;
+  };
+})
