From: =?utf-8?q?Oliver_J=C3=B5gar?= <me@treier.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-reaimgui-extension: init at 0.10.0.5
Date: Tue, 10 Nov 2026 17:41:09 +0000
Message-ID: <586277.patch.0f70d9d8b62f@nixpkgs.nixlore.dev>
In-Reply-To: <586277@nixpkgs.nixlore.dev>
References: <586277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586277/commits/0f70d9d8b62f3b80d7a2327c0f62cc9c10e71212
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/reaper-reaimgui-extension/package.nix  | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/re/reaper-reaimgui-extension/package.nix

diff --git a/pkgs/by-name/re/reaper-reaimgui-extension/package.nix b/pkgs/by-name/re/reaper-reaimgui-extension/package.nix
new file mode 100644
index 000000000000..da583126ee84
--- /dev/null
+++ b/pkgs/by-name/re/reaper-reaimgui-extension/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  meson,
+  ninja,
+  pkg-config,
+  gitMinimal,
+  boost,
+  fontconfig,
+  freetype,
+  libjpeg,
+  gtest,
+  gtk3,
+  libepoxy,
+  md4c,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reaper-reaimgui-extension";
+  version = "0.10.0.5";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "cfillion";
+    repo = "reaimgui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qFY5Yc7Nl3h9ay3AsBQYXSxHLAZ8C+f+ZkfOlA93TcU=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gitMinimal
+  ];
+
+  buildInputs = [
+    boost
+    fontconfig
+    freetype
+    libjpeg
+    gtest
+    gtk3
+    libepoxy
+    md4c
+  ];
+
+  mesonFlags = [
+    "-Db_lto=false" # plugin needed to handle lto object -> undefined reference to ...
+    "-Dwerror=false"
+    "-Dresource_path=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "ReaScript binding for Dear ImGui";
+    longDescription = ''
+      ReaImGui is a ReaScript binding and REAPER backend for the Dear ImGui
+      toolkit. It adds ReaScript API functions for creating GPU-rendered
+      GUI interfaces.
+    '';
+    homepage = "https://codeberg.org/cfillion/reaimgui";
+    changelog = "https://codeberg.org/cfillion/reaimgui/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ treierxyz ];
+  };
+})
