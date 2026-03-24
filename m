From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mppenc: init at 1.16
Date: Tue, 24 Mar 2026 23:06:53 +0000
Message-ID: <503190.patch.4487f8fa92f3@nixpkgs.nixlore.dev>
In-Reply-To: <503190@nixpkgs.nixlore.dev>
References: <503190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503190/commits/4487f8fa92f33ca808d516375e8bca376da71894
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mppenc/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/mp/mppenc/package.nix

diff --git a/pkgs/by-name/mp/mppenc/package.nix b/pkgs/by-name/mp/mppenc/package.nix
new file mode 100644
index 000000000000..de794e22d2ec
--- /dev/null
+++ b/pkgs/by-name/mp/mppenc/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mppenc";
+  version = "1.16";
+
+  src = fetchurl {
+    url = "https://files.musepack.net/source/mppenc-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-+QeBhWynts4exwMzIfrbzQT+Jk0DScILSa0F98smVa0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://salsa.debian.org/multimedia-team/mppenc/-/raw/c4106cab41261d6228e054a09272d662206c9fe5/debian/patches/kfreebsd-gnu_ftbfs.diff";
+      hash = "sha256-vM9KcS8y0ad3zOSpzqeBRVb2XYwDpqfkhzccpHqoBD8=";
+    })
+    (fetchpatch {
+      url = "https://salsa.debian.org/multimedia-team/mppenc/-/raw/a8e9ac3e110db50f8048f7cc54bace7a0110ea2e/debian/patches/cmake-4.patch";
+      hash = "sha256-zCDZBQ3jFROVKu+3LYkLj6mAqHBceJvMWs/A7kPGnYY=";
+    })
+  ];
+
+  meta = {
+    description = "Musepack lossy audio codec encoder";
+    homepage = "https://www.musepack.net";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      Renna42
+    ];
+    mainProgram = "mppenc";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
