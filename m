From: "Julian Mutter" <julian.mutter@comumail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smath-studio: init at 1.5.0.9678
Date: Sun, 16 Aug 2026 10:17:06 +0000
Message-ID: <553276.patch.619c277c3383@nixpkgs.nixlore.dev>
In-Reply-To: <553276@nixpkgs.nixlore.dev>
References: <553276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553276/commits/619c277c3383e22df9d8d32cb8867f4511e73c0d
X-GitHub-Login: Frajul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smath-studio/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sm/smath-studio/package.nix

diff --git a/pkgs/by-name/sm/smath-studio/package.nix b/pkgs/by-name/sm/smath-studio/package.nix
new file mode 100644
index 000000000000..f39a1a80316b
--- /dev/null
+++ b/pkgs/by-name/sm/smath-studio/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  libgdiplus,
+}:
+let
+  pname = "smath-studio";
+  version = "1.5.0.9678";
+
+  src = fetchurl {
+    # The code after /Download/ changes per release
+    url = "https://smath.com/en-US/files/Download/c4zCE/SMathStudioDesktop.1_5_0_9678.x86_64.ubuntu-22_04.glibc2.35.AppImage";
+    hash = "sha256-6lnuRnhoH6E+jIZXSgb/Pz9wE9nVAbduDHrkKCKKH+Y=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      gtk2
+    ];
+
+  profile = ''
+    export LD_PRELOAD="${libgdiplus}/lib/libgdiplus.so.0"
+  '';
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/*.desktop -t $out/share/applications
+    sed -i "s|^Exec=.*|Exec=smath-studio %U|" $out/share/applications/*.desktop
+
+    # Package icons into /apps directory
+    for icon in ${appimageContents}/usr/share/icons/hicolor/*/*.png; do
+      if [ -f "$icon" ]; then
+        size=$(basename $(dirname "$icon"))
+        install -m 444 -D "$icon" "$out/share/icons/hicolor/$size/apps/smath.png"
+      fi
+    done
+  '';
+
+  meta = with lib; {
+    description = "Tiny, powerful, free mathematical program with WYSIWYG editor and complete units of measurements support";
+    homepage = "https://smath.com/";
+    license = licenses.unfree; # SMath is freeware, but closed source
+    maintainers = with maintainers; [ frajul ];
+    mainProgram = "smath-studio";
+    platforms = [ "x86_64-linux" ];
+  };
+}
