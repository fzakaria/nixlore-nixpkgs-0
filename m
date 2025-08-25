From: "Fea" <feathecutie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasin-nanpa-helvetica: init at 4.0.2
Date: Mon, 25 Aug 2025 16:32:26 +0000
Message-ID: <436817.patch.e2f507a2b61f@nixpkgs.nixlore.dev>
In-Reply-To: <436817@nixpkgs.nixlore.dev>
References: <436817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436817/commits/e2f507a2b61ff9a7c2f0d497098ca9b3c9e6b602
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/nasin-nanpa-helvetica/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/na/nasin-nanpa-helvetica/package.nix

diff --git a/pkgs/by-name/na/nasin-nanpa-helvetica/package.nix b/pkgs/by-name/na/nasin-nanpa-helvetica/package.nix
new file mode 100644
index 000000000000..857ebeed240c
--- /dev/null
+++ b/pkgs/by-name/na/nasin-nanpa-helvetica/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nasin-nanpa-helvetica";
+  version = "4.0.2";
+
+  src = fetchurl {
+    url = "https://github.com/ETBCOR/nasin-nanpa/releases/download/n${version}/nasin-nanpa-${version}-Helvetica.otf";
+    hash = "sha256-isteUDpgdHufXYkcbsC7wbT+e4LzArFe42Tw9wfj04E=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/opentype
+    cp $src $out/share/fonts/opentype/nasin-nanpa-helvetica.otf
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/ETBCOR/nasin-nanpa";
+    description = ''UCSUR OpenType monospaced font for the Toki Pona writing system, Sitelen Pona ("Discord" version; makes UCSUR visible in vanilla Discord)'';
+    longDescription = ''
+      ni li nasin pi sitelen pona.
+      sitelen ale pi nasin ni li sama mute weka.
+      sitelen pi nasin ni li lon nasin UCSUR kin.
+    '';
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ feathecutie ];
+  };
+}
