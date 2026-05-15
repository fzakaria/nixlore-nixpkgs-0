From: "Tarinaky" <tarinaky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slopsmith: init at 0.2.8
Date: Fri, 15 May 2026 15:54:54 +0000
Message-ID: <520532.patch.225515789f6a@nixpkgs.nixlore.dev>
In-Reply-To: <520532@nixpkgs.nixlore.dev>
References: <520532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520532/commits/225515789f6a4fa4e5e66be0a04839683f6aee65
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slopsmith/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/sl/slopsmith/package.nix

diff --git a/pkgs/by-name/sl/slopsmith/package.nix b/pkgs/by-name/sl/slopsmith/package.nix
new file mode 100644
index 000000000000..2f08d5eb84cf
--- /dev/null
+++ b/pkgs/by-name/sl/slopsmith/package.nix
@@ -0,0 +1,68 @@
+{
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  lib,
+  libxshmfence,
+  wayland,
+  wayland-protocols,
+}:
+let
+  pname = "slopsmith";
+  version = "0.2.8";
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/byrongamatos/slopsmith-desktop/releases/download/v${version}/Slopsmith-${version}.AppImage";
+    hash = "sha256-VYO/lUEBbunAom4S3JxqwDrIY2E8hllBL3Qdfgv0OF8=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "Slopsmith";
+    comment = "Browse, play and practice CDLC from CustomsForge";
+    desktopName = "Slopsmith";
+    noDisplay = false;
+    exec = "slopsmith";
+    terminal = false;
+    mimeTypes = [ ];
+    categories = [
+      "Game"
+      "Education"
+      "Audio"
+    ];
+    keywords = [
+      "guitar"
+      "music"
+      "vst"
+    ];
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  extraArgs = {
+    strictDeps = true;
+  };
+
+  extraInstallCommands = ''
+    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+  '';
+
+  extraPkgs = _: [
+    libxshmfence
+    wayland
+    wayland-protocols
+  ];
+
+  meta = with lib; {
+    description = "Browse, play and practice CDLC from CustomsForge";
+    homepage = "https://github.com/byrongamatos/slopsmith";
+    license = lib.licenses.agpl3Only;
+    maintainers = with maintainers; [ tarinaky ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "slopsmith";
+  };
+}
