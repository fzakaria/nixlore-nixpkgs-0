From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interpreter-workstation: init at latest
Date: Sun, 30 Aug 2026 18:29:57 +0000
Message-ID: <558126.patch.bb133d2bfd9b@nixpkgs.nixlore.dev>
In-Reply-To: <558126@nixpkgs.nixlore.dev>
References: <558126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558126/commits/bb133d2bfd9bdfa2d936d6294c14ae7f525bced0
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/interpreter-workstation/package.nix    | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/in/interpreter-workstation/package.nix

diff --git a/pkgs/by-name/in/interpreter-workstation/package.nix b/pkgs/by-name/in/interpreter-workstation/package.nix
new file mode 100644
index 000000000000..f69ae762e3b0
--- /dev/null
+++ b/pkgs/by-name/in/interpreter-workstation/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "interpreter-workstation";
+  version = "latest";
+
+  src = fetchurl {
+    url = "https://openinterpreter.com/download/linux/appimage";
+    hash = "sha256-fJXSmrT/UaEjK+OUaqQt/jGkE/8gKXTi1qv9EOawQGk=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  profile = ''
+    export APPIMAGE=true
+  '';
+
+  # Dependencies needed at runtime by the AppImage binary
+  extraPkgs =
+    pkgs: with pkgs; [
+      bubblewrap
+      ripgrep
+    ];
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D ${appimageContents}/interpreter.desktop -t $out/share/applications/
+
+      if [ -f "${appimageContents}/interpreter.png" ]; then
+        install -m 444 -D ${appimageContents}/interpreter.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+      elif [ -f "${appimageContents}/.DirIcon" ]; then
+        install -m 444 -D ${appimageContents}/.DirIcon $out/share/icons/hicolor/512x512/apps/${pname}.png
+      fi
+
+      substituteInPlace $out/share/applications/interpreter.desktop \
+        --replace-fail "Exec=AppRun" "Exec=${pname}"
+    '';
+
+  meta = {
+    description = "The desktop agent. Interpreter lets you work alongside agents that can edit your documents, fill PDF forms, and more.";
+    homepage = "https://www.openinterpreter.com/desktop";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _2hexed ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "interpreter-workstation";
+  };
+}
