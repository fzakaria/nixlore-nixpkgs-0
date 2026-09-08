From: "Friendliness" <friendliness@friendliness.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add friendliness
Date: Tue, 08 Sep 2026 18:19:37 +0000
Message-ID: <561357.patch.0c1c1ee15f4b@nixpkgs.nixlore.dev>
In-Reply-To: <561357@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357/commits/0c1c1ee15f4b7cbffccdf76fdc6d57ed904e7f98
X-GitHub-Login: Friendliness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  7 ++++
 pkgs/by-name/el/elegoo-slicer/package.nix | 44 +++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/el/elegoo-slicer/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 599e79d45e15..248859b6565d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9836,6 +9836,13 @@
     githubId = 11352905;
     name = "Friedrich Altheide";
   };
+  friendliness = {
+    github = "Friendliness";
+    githubId = 62225953;
+    email = "friendliness@friendliness.me";
+    name = "Friendliness";
+    keys = [ { fingerprint = "3892 0508 730E 04A9 981E  17AD B189 AC84 3D18 D74A"; } ];
+  };
   frlan = {
     email = "frank@frank.uvena.de";
     github = "frlan";
diff --git a/pkgs/by-name/el/elegoo-slicer/package.nix b/pkgs/by-name/el/elegoo-slicer/package.nix
new file mode 100644
index 000000000000..357284cb9fe7
--- /dev/null
+++ b/pkgs/by-name/el/elegoo-slicer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "elegoo-slicer";
+  version = "1.5.3.5";
+
+  src = fetchurl {
+    url = "https://github.com/elegooofficial/ElegooSlicer/releases/download/v${version}/ElegooSlicer_Linux_V${version}.AppImage";
+    hash = "sha256-ezs/CODQ1Ru0cshYZdG+mwwoOFQj2rocsMOyJdAQGvw=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.webkitgtk_4_1
+    pkgs.libsoup_3
+  ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/com.orcaslicer.ElegooSlicer.desktop \
+      "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop"
+
+    install -Dm444 ${appimageContents}/ElegooSlicer.png \
+      "$out/share/icons/hicolor/256x256/apps/ElegooSlicer.png"
+
+    substituteInPlace "$out/share/applications/com.orcaslicer.ElegooSlicer.desktop" --replace-fail "Exec=AppRun %F" "Exec=$out/bin/elegoo-slicer %F" --replace-fail "X-KDE-RunOnDiscreteGpu=true" ""
+  '';
+
+  meta = {
+    description = "Open-source slicer compatible with most FDM printers";
+    homepage = "https://github.com/elegooofficial/ElegooSlicer";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "elegoo-slicer";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ friendliness ];
+  };
+}
