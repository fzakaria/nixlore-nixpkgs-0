From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaimgui: init at 0.10.0.2
Date: Sat, 22 Nov 2025 14:52:36 +0000
Message-ID: <464016.patch.c2e057c630e0@nixpkgs.nixlore.dev>
In-Reply-To: <464016@nixpkgs.nixlore.dev>
References: <464016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464016/commits/c2e057c630e0bbc6bd1b7128c9fc1e3b1dea597e
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaimgui/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/re/reaimgui/package.nix

diff --git a/pkgs/by-name/re/reaimgui/package.nix b/pkgs/by-name/re/reaimgui/package.nix
new file mode 100644
index 000000000000..7e2cef9addf4
--- /dev/null
+++ b/pkgs/by-name/re/reaimgui/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  fontconfig,
+  freetype,
+  pkg-config,
+  boost,
+  libjpeg,
+  md4c,
+  gitMinimal,
+  libepoxy,
+  gtk3,
+  ninja,
+  writableTmpDirAsHomeHook,
+  imgui,
+  gtest,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reaimgui";
+  version = "0.10.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cfillion";
+    repo = "reaimgui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6s60fQ7NsMAbtoGUCogje2p1Pf3LuPVmwQvNAMOR260=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "b_lto=true" "b_lto=false" \
+      --replace-fail "werror=true" "werror=false"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    writableTmpDirAsHomeHook
+    gtest
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    boost
+    libjpeg
+    md4c
+    gitMinimal
+    libepoxy
+    gtk3
+    imgui
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/UserPlugins
+    install -Dm755 reaper_imgui-${stdenv.hostPlatform.parsed.cpu.name}.so $out/UserPlugins
+
+    mkdir -p $out/Data
+    cp reaper_imgui_doc.html $out/Data
+
+    SCRIPTS="$out/Scripts/ReaTeam Extensions/API"
+    mkdir -p "$SCRIPTS"
+    cp imgui.py "$SCRIPTS"
+    cp /build/source/shims/imgui.lua "$SCRIPTS"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ReaScript binding and REAPER backend for the Dear ImGui toolkit";
+    homepage = "https://github.com/cfillion/reaimgui";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.lgpl3 ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
