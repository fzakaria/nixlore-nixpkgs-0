From: "nmatavka" <nematavka@teksavvy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: publish nix packaging for 7.0
Date: Wed, 20 May 2026 22:10:32 +0000
Message-ID: <522400.patch.616cda04921e@nixpkgs.nixlore.dev>
In-Reply-To: <522400@nixpkgs.nixlore.dev>
References: <522400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522400/commits/616cda04921e3e9387e4729f59eb902fe1115968
X-GitHub-Login: nmatavka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshare/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wi/wireshare/package.nix

diff --git a/pkgs/by-name/wi/wireshare/package.nix b/pkgs/by-name/wi/wireshare/package.nix
new file mode 100644
index 000000000000..0b5544429d82
--- /dev/null
+++ b/pkgs/by-name/wi/wireshare/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchurl
+, jdk21
+, gradle
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wireshare";
+  version = "7.0";
+
+  src = fetchurl {
+    url = "https://github.com/nmatavka/hermes-wireshare/releases/download/release/7.0/WireShare-7.0-source.tar.gz";
+    sha256 = "07bzlbdq52vli2q11xzzl4z4cv0gb08dmdzb3sqnzyqynw3hpvgg";
+  };
+
+  nativeBuildInputs = [ gradle jdk21 ];
+
+  buildPhase = ''
+    export JAVA_HOME=${jdk21}
+    ./gradlew --no-daemon wireShareJar
+  '';
+
+  installPhase = ''
+    install -d $out/bin $out/share/wireshare
+    install -m755 packaging/common/launchers/WireShare $out/bin/WireShare
+    install -m644 WireShare.jar $out/share/wireshare/WireShare.jar
+    install -Dm644 packaging/common/app/cx.hermes.WireShare.desktop $out/share/applications/cx.hermes.WireShare.desktop
+    install -Dm644 packaging/common/app/cx.hermes.WireShare.metainfo.xml $out/share/metainfo/cx.hermes.WireShare.metainfo.xml
+    cp -a packaging/common/icons $out/share/
+  '';
+
+  meta = with lib; {
+    description = "Peer-to-peer sharing for Gnutella, BitTorrent, magnet, and eD2k";
+    homepage = "https://github.com/nmatavka/hermes-wireshare";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    mainProgram = "WireShare";
+  };
+}
