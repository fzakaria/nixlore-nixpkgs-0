From: "kxyang" <kx.yang.apply@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebased: init at 1.1.5
Date: Tue, 30 Jun 2026 17:29:04 +0000
Message-ID: <537132.patch.1b0698f3e7aa@nixpkgs.nixlore.dev>
In-Reply-To: <537132@nixpkgs.nixlore.dev>
References: <537132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537132/commits/1b0698f3e7aaad8d0ba168349cf77ba35b7a371c
X-GitHub-Login: Oops418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rebased/package.nix | 77 +++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/re/rebased/package.nix

diff --git a/pkgs/by-name/re/rebased/package.nix b/pkgs/by-name/re/rebased/package.nix
new file mode 100644
index 000000000000..f5daf16c64ea
--- /dev/null
+++ b/pkgs/by-name/re/rebased/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  git,
+}:
+
+let
+  pname = "rebased";
+  version = "1.1.5";
+
+  src = fetchurl {
+    url =
+      {
+        x86_64-linux = "https://github.com/DetachHead/rebased/releases/download/${version}/Rebased-x86_64.AppImage";
+        aarch64-linux = "https://github.com/DetachHead/rebased/releases/download/${version}/Rebased-aarch64.AppImage";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    hash =
+      {
+        x86_64-linux = "sha256-AJumwyhrt0kD+TrG5uFFSymJt+YupXhoEtjIRNlYzuc=";
+        aarch64-linux = "sha256-G4YT1SCzRM5cjuT2RH4o1UL1Jv4AMT0iqqjyHrSuknA=";
+      }
+      .${stdenv.hostPlatform.system};
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "rebased";
+    exec = "rebased %U";
+    icon = "rebased";
+    desktopName = "Rebased";
+    comment = "A git client based on the IntelliJ platform";
+    categories = [
+      "Development"
+      "IDE"
+    ];
+    startupWMClass = "jetbrains-rebased";
+    startupNotify = true;
+  };
+in
+(appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    git
+  ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/usr/bin/idea.svg \
+      $out/share/icons/hicolor/scalable/apps/rebased.svg
+    install -Dm444 ${desktopItem}/share/applications/*.desktop \
+      -t $out/share/applications
+  '';
+
+  meta = {
+    description = "Git client based on the IntelliJ platform";
+    homepage = "https://github.com/DetachHead/rebased";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "rebased";
+    maintainers = with lib.maintainers; [ Oops418 ];
+  };
+}).overrideAttrs
+  (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  })
