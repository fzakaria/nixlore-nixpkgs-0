From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netextender: init at 10.3.0-21
Date: Fri, 12 Sep 2025 13:35:10 +0000
Message-ID: <442374.patch.11c26a257d55@nixpkgs.nixlore.dev>
In-Reply-To: <442374@nixpkgs.nixlore.dev>
References: <442374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442374/commits/11c26a257d55c2213205ba1bf8c918cb2eee5908
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netextender/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ne/netextender/package.nix

diff --git a/pkgs/by-name/ne/netextender/package.nix b/pkgs/by-name/ne/netextender/package.nix
new file mode 100644
index 000000000000..740f603261c0
--- /dev/null
+++ b/pkgs/by-name/ne/netextender/package.nix
@@ -0,0 +1,67 @@
+{
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  gtk2,
+  webkitgtk_4_1,
+  stdenv,
+  lib,
+  makeWrapper,
+  iproute2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netextender";
+  version = "10.3.0-21";
+
+  src = fetchurl {
+    url = "https://software.sonicwall.com/NetExtender/NetExtender-linux-amd64-${finalAttrs.version}.deb";
+    hash = "sha256-GmPEXGzQ6iT+jgwhNuTv9SzHry+84AbrrkOckPv+pc4=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk2
+    webkitgtk_4_1
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libwebkit2gtk-4.0.so.37"
+    "libjavascriptcoregtk-4.0.so.18"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{netextender,applications}
+    mkdir $out/bin
+
+    mv usr/local/netextender/locales $out/share/netextender
+    mv usr/local/netextender/{NEService,nxcli,wg,wg-quick,wireguard-go} $out/bin
+    mv usr/local/netextender/com.sonicwall.NetExtender.desktop $out/share/applications
+    mv usr/local/netextender/NetExtender_webkit2_41 $out/bin/NetExtender
+
+    sed -i "s,Icon=/usr/local/netextender/nx-icon.png,Icon=$out/share/netextender/nx-icon.png,g" $out/share/applications/com.sonicwall.NetExtender.desktop
+    sed -i "s,Exec=/usr/local/netextender/NetExtender,Exec=$out/bin/NetExtender,g" $out/share/applications/com.sonicwall.NetExtender.desktop
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/NEService --prefix PATH : "${lib.makeBinPath [ iproute2 ]}"
+  '';
+
+  meta = {
+    homepage = "https://www.sonicwall.com";
+    description = "SonicWall NetExtender Enterprise VPN Client";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.JacoMalan1 ];
+    mainProgram = "NetExtender";
+  };
+})
