From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopanda2: init at 2.8.3
Date: Fri, 06 Nov 2026 23:38:01 +0000
Message-ID: <584203.patch.f0bda73ac863@nixpkgs.nixlore.dev>
In-Reply-To: <584203@nixpkgs.nixlore.dev>
References: <584203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584203/commits/f0bda73ac8632a62c5ea9a845cdbb5c92cdc843a
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopanda2/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/go/gopanda2/package.nix

diff --git a/pkgs/by-name/go/gopanda2/package.nix b/pkgs/by-name/go/gopanda2/package.nix
new file mode 100644
index 000000000000..ce99f56ca0b7
--- /dev/null
+++ b/pkgs/by-name/go/gopanda2/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "gopanda2";
+  version = "2.8.3";
+
+  src = fetchurl {
+    url = "https://pandanet-igs.com/gopanda2/download/GoPanda2-${version}.AppImage";
+    hash = "sha256-bnAiQwpruEopYn9JPYxnI/fAGI6xeu7H9ZBbOyMg6ug=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/gopanda2.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/gopanda2.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=gopanda2'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = {
+    description = "Client for the Pandanet-IGS Go server";
+    homepage = "https://pandanet-igs.com/communities/gopanda2";
+    license = lib.licenses.unfreeRedistributable;
+    mainProgram = "gopanda2";
+    maintainers = with lib.maintainers; [ chessai ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
