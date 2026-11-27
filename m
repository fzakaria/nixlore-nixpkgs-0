From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet-desktop: init at 3.0.1
Date: Fri, 27 Nov 2026 12:11:53 +0000
Message-ID: <594075.patch.ae24c0fdd872@nixpkgs.nixlore.dev>
In-Reply-To: <594075@nixpkgs.nixlore.dev>
References: <594075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594075/commits/ae24c0fdd872271c2cb734987c60a478555a2f5c
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/silverbullet-desktop/package.nix       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/si/silverbullet-desktop/package.nix

diff --git a/pkgs/by-name/si/silverbullet-desktop/package.nix b/pkgs/by-name/si/silverbullet-desktop/package.nix
new file mode 100644
index 000000000000..83b91db8b950
--- /dev/null
+++ b/pkgs/by-name/si/silverbullet-desktop/package.nix
@@ -0,0 +1,48 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  stdenvNoCC,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "silverbullet-desktop";
+  version = "3.0.1";
+
+  src =
+    let
+      sources = {
+        x86_64-linux = {
+          arch = "x86_64";
+          hash = "sha256-bLKi9nct+kPajhgtWiiAX9J6OD8bPaAsFyuZiKlPF5g=";
+        };
+        aarch64-linux = {
+          arch = "arm64";
+          hash = "sha256-Km2BgLvlv+IjftnhYDsbQjkqaS7IxEb5O/v0hsQCkVo=";
+        };
+      };
+      inherit (stdenvNoCC.hostPlatform) system;
+    in
+    fetchurl {
+      url = "https://release.silverbullet.md/electron/artifacts/${finalAttrs.version}/linux/x64/SilverBullet-${finalAttrs.version}-linux-${sources.${system}.arch}.AppImage";
+      inherit (sources.${system}) hash;
+    };
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/silverbullet.desktop \
+      $out/share/applications/silverbullet.desktop
+    substituteInPlace $out/share/applications/silverbullet.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share/
+  '';
+  meta = {
+    description = "Desktop client for SilverBullet, a markdown-based note-taking app.";
+    homepage = "https://silverbullet.md";
+    license = lib.licenses.unfree;
+    mainProgram = "silverbullet-desktop";
+    maintainers = with lib.maintainers; [ gs-101 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
