From: "vaavaav" <the.jprp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript-fonts: init at 1.0.0-91edd6
Date: Tue, 11 Nov 2025 14:04:26 +0000
Message-ID: <460669.patch.d32e89c5f838@nixpkgs.nixlore.dev>
In-Reply-To: <460669@nixpkgs.nixlore.dev>
References: <460669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460669/commits/d32e89c5f838e0d093f94d8bd3e5ba3ca8c7f0d4
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostscript-fonts/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostscript-fonts/package.nix

diff --git a/pkgs/by-name/gh/ghostscript-fonts/package.nix b/pkgs/by-name/gh/ghostscript-fonts/package.nix
new file mode 100644
index 000000000000..a8afb88240ea
--- /dev/null
+++ b/pkgs/by-name/gh/ghostscript-fonts/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenvNoCC,
+  fetchgit,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  name = "ghostscript-fonts";
+  version = "1.0.0-${"src.rev:0:7"}";
+  src = fetchgit {
+    url = "git://git.ghostscript.com/urw-core35-fonts.git";
+    rev = "91edd6ece36e84a1c6d63a1cf63a1a6d84bd443a";
+    hash = "sha256-T4Pcp1sv+WVl9UVdyVm6kSangEFuWarJ8xJ0CC3GyT8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ${src}/*.ttf -t $out/share/fonts/truetype
+    install -Dm644 ${src}/*.otf -t $out/share/fonts/opentype
+    install -Dm644 ${src}/*.{afm,t1} -t $out/share/fonts/type1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ghostscript fonts";
+    longDescription = ''
+      This package provides the Ghostscript fonts, which are a set of free
+      alternatives to the standard 35 PostScript fonts defined by Adobe. These
+      fonts are widely used in desktop publishing, graphic design, and printing
+      applications.
+      This package includes TrueType, OpenType, and
+      Type 1 font formats for the follwoing fonts: C059, D050000L, NimbusSansNarrow,
+      NumbusMonoPS, NumbusRoman, NumbusSans, P052, StandardSymbolsPS, URWBookman,
+      URWGothic, and Z003.
+    '';
+    homepage = "https://ghostscript.com";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ vaavaav ];
+  };
+}
