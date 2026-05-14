From: "Benedikt Weyer" <bw.development@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwhispr: init at 1.10.3
Date: Thu, 14 May 2026 13:20:16 +0000
Message-ID: <520102.patch.22df3bd3ecf3@nixpkgs.nixlore.dev>
In-Reply-To: <520102@nixpkgs.nixlore.dev>
References: <520102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520102/commits/22df3bd3ecf32db830c96a86a62a25e91263ad93
X-GitHub-Login: benedikt-weyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 +++
 pkgs/by-name/op/openwhispr/package.nix | 72 ++++++++++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/op/openwhispr/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f37d258ffffe..4620b9e3da45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3593,6 +3593,12 @@
     githubId = 32903896;
     keys = [ { fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976"; } ];
   };
+  benediktweyer = {
+    name = "Benedikt Weyer";
+    email = "bw.development@pm.me";
+    github = "benedikt-weyer";
+    githubId = 105204092;
+  };
   bengsparks = {
     email = "benjamin.sparks@protonmail.com";
     github = "bengsparks";
diff --git a/pkgs/by-name/op/openwhispr/package.nix b/pkgs/by-name/op/openwhispr/package.nix
new file mode 100644
index 000000000000..36bb2c409950
--- /dev/null
+++ b/pkgs/by-name/op/openwhispr/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  runCommand,
+}:
+
+let
+  pname = "openwhispr";
+  version = "1.10.3";
+
+  src = fetchurl {
+    url = "https://github.com/OpenWhispr/openwhispr/releases/download/v${version}/OpenWhispr-${version}-linux-x86_64.AppImage";
+    hash = "sha256-yaqvM2RHcInkrgQwljXtv/IlkGAHj6fz1/8nBp2WzG0=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+
+  # Start Electron from the extracted app dir so utilityProcess worker imports
+  # resolve against the packaged resources instead of the caller's cwd.
+  patchedAppimageContents = runCommand "${pname}-${version}-patched-appdir" { } ''
+        cp -r ${appimageContents} $out
+        chmod -R u+w $out
+
+        # Removing linux-fast-paste to use the ydtool fallback because of the primary method beeing defect on at least GNOME Wayland
+        rm -f $out/resources/bin/linux-fast-paste
+
+        substituteInPlace $out/open-whispr \
+          --replace-fail 'exec -a "$0" "$HERE/open-whispr-app" "''${FLAGS[@]}" "$@"' \
+                         'cd "$HERE"
+    exec -a "$0" "$HERE/open-whispr-app" "''${FLAGS[@]}" "$@"'
+  '';
+in
+(appimageTools.wrapAppImage {
+  inherit pname version;
+  src = patchedAppimageContents;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      unzip
+    ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/open-whispr.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/open-whispr.png \
+      -t $out/share/icons/hicolor/256x256/apps
+
+    substituteInPlace $out/share/applications/open-whispr.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
+  '';
+
+  meta = {
+    description = "Privacy-first desktop voice dictation, meeting transcription, and notes app";
+    longDescription = ''
+      OpenWhispr is a cross-platform desktop application for voice dictation,
+      meeting transcription, notes, and AI-assisted actions.
+    '';
+    homepage = "https://github.com/OpenWhispr/openwhispr";
+    changelog = "https://github.com/OpenWhispr/openwhispr/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "openwhispr";
+    maintainers = with lib.maintainers; [ benediktweyer ];
+    platforms = [ "x86_64-linux" ];
+  };
+}).overrideAttrs
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+  }
