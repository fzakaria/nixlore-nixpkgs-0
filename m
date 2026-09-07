From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sdcc_4_5: init at 4.5.0
Date: Mon, 07 Sep 2026 19:57:32 +0000
Message-ID: <561005.patch.b161f5b761c5@nixpkgs.nixlore.dev>
In-Reply-To: <561005@nixpkgs.nixlore.dev>
References: <561005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561005/commits/b161f5b761c5e880c3b06a4473c774955e76c9e8
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdcc_4_5/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdcc_4_5/package.nix

diff --git a/pkgs/by-name/sd/sdcc_4_5/package.nix b/pkgs/by-name/sd/sdcc_4_5/package.nix
new file mode 100644
index 000000000000..6f7ab6bb77d9
--- /dev/null
+++ b/pkgs/by-name/sd/sdcc_4_5/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  sdcc,
+  fetchurl,
+  fetchpatch,
+  autoconf,
+  texinfo,
+}:
+
+sdcc.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    __structuredAttrs = true;
+
+    version = "4.5.0";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/sdcc/sdcc-src-${finalAttrs.version}.tar.bz2";
+      hash = "sha256-1QMEN/tDa7HZOo29v7RrqqYGEzGPT7P1hx1ygV0e7YA=";
+    };
+
+    outputs = [
+      "out"
+      "doc"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      "man"
+    ];
+
+    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [
+      autoconf
+      texinfo
+    ];
+
+    patches = [
+      # Fix build with gcc15
+      # https://sourceforge.net/p/sdcc/bugs/3846/
+      (fetchpatch {
+        name = "sdcc-fix-aslink-elf-signature.patch";
+        url = "https://src.fedoraproject.org/rpms/sdcc/raw/4a7c2a7e32369461eb451fc6f4d678a010135afc/f/sdcc-4.4.0-aslink.patch";
+        hash = "sha256-xGilNetecPBj2VV3ebmln5BKqs3OoWFf6y2S3TBTHMQ=";
+      })
+    ];
+
+    postPatch = ''
+      echo '.PHONY: install' >> sim/ucsim/Makefile.in
+    '';
+  }
+)
