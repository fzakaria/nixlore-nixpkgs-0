From: "asimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epson-tm-t88vi: init at 3.0.0.0
Date: Sun, 28 Sep 2025 12:49:40 +0000
Message-ID: <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
In-Reply-To: <446904@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904/commits/ac07cc261b802a2654a9fbd615b7bfd158434c5a
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epson-tm-t88vi/package.nix | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ep/epson-tm-t88vi/package.nix

diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
new file mode 100644
index 000000000000..087ff81d59fc
--- /dev/null
+++ b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchzip,
+  lib,
+  stdenv,
+  cmake,
+  cups,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "epson-tm-t88vi";
+  version = "3.0.0.0";
+
+  src = fetchzip {
+    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/35/42/b1a708bb8b21d7a68ae7394287db440974b68a0e/tmx-cups-src-ImpactReceipt-${finalAttrs.version}_pck_e.zip";
+    hash = "sha256-c6VpnNXYebkDkK9kcTZ/ILE8pD/qSWKCHYqkHV+WIkc=";
+  };
+
+  buildInputs = [ cups ];
+  nativeBuildInputs = [ cmake ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar xf $src/tmx-cups-src-ThermalReceipt-${finalAttrs.version}.tar.gz --strip-components=1
+
+    runHook postUnpack
+  '';
+
+  postPatch = ''
+    substituteInPlace ./ppd/*.ppd --replace-fail "rastertotmtr" "$out/lib/cups/filter/rastertotmtr"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Ds ./rastertotmtr $out/lib/cups/filter/rastertotmtr
+    install ../ppd/*.ppd -Dt $out/share/cups/model/EPSON
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "EPSON TM Series T88VI Series Printer Driver for Linux";
+    downloadPage = "https://epson.com/Support/Point-of-Sale/OmniLink-Printers/Epson-TM-T88VI-Series/s/SPT_C31CE94061?review-filter=Linux";
+    homepage = "https://www.epson.com/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ allsimon ];
+  };
+})
