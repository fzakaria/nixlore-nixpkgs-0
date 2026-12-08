From: "Aryan" <aryan.chaudhary.akb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music0-bin: init at 1.0.3
Date: Tue, 08 Dec 2026 18:09:22 +0000
Message-ID: <599515.patch.04c8c81e592b@nixpkgs.nixlore.dev>
In-Reply-To: <599515@nixpkgs.nixlore.dev>
References: <599515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599515/commits/04c8c81e592bece783067b7397e1de9966046afa
X-GitHub-Login: ARYAN007H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music0-bin/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mu/music0-bin/package.nix

diff --git a/pkgs/by-name/mu/music0-bin/package.nix b/pkgs/by-name/mu/music0-bin/package.nix
new file mode 100644
index 000000000000..dd009c290cb6
--- /dev/null
+++ b/pkgs/by-name/mu/music0-bin/package.nix
@@ -0,0 +1,55 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+
+let
+  pname = "music0-bin";
+  version = "1.0.3";
+
+  src = fetchurl {
+    url = "https://github.com/ARYAN007H/music0/releases/download/v${version}/music0-linux-x86_64.AppImage";
+    hash = "sha256-Iz8JijFxf/A05djMJt03szd+xidXduxWQkkSjyM9pP4=";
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
+      alsa-lib
+      libGL
+      libxkbcommon
+    ];
+
+  extraInstallCommands = ''
+    # Older nixpkgs names the launcher after pname-version; current ones use
+    # pname. Normalise to the plain command name in both cases.
+    if [ -e $out/bin/music0-bin-${version} ]; then
+      mv $out/bin/music0-bin-${version} $out/bin/music0-bin
+    fi
+
+    install -m 444 -D ${appimageContents}/io.github.aryan007h.Music0.desktop \
+      $out/share/applications/io.github.aryan007h.Music0.desktop
+    substituteInPlace $out/share/applications/io.github.aryan007h.Music0.desktop \
+      --replace-fail "Exec=music0" "Exec=music0-bin"
+
+    install -m 444 -D ${appimageContents}/io.github.aryan007h.Music0.png \
+      $out/share/icons/hicolor/512x512/apps/io.github.aryan007h.Music0.png
+  '';
+
+  meta = {
+    description = "Material 3 music player for a local library and online streaming";
+    homepage = "https://github.com/ARYAN007H/music0";
+    license = lib.licenses.mit;
+    mainProgram = "music0-bin";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.aryan007h ];
+  };
+}
