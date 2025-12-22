From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playhouse: init at 1.2
Date: Mon, 22 Dec 2025 08:48:46 +0000
Message-ID: <473216.patch.949a6daa2fa4@nixpkgs.nixlore.dev>
In-Reply-To: <473216@nixpkgs.nixlore.dev>
References: <473216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473216/commits/949a6daa2fa4c48fd97394144bea22a7b8ba0b3d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playhouse/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/pl/playhouse/package.nix

diff --git a/pkgs/by-name/pl/playhouse/package.nix b/pkgs/by-name/pl/playhouse/package.nix
new file mode 100644
index 000000000000..066faacebd53
--- /dev/null
+++ b/pkgs/by-name/pl/playhouse/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gjs,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  webkitgtk_6_0,
+  gtksourceview5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "playhouse";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "sonnyp";
+    repo = "Playhouse";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-3W4Hl1NTA39TGWDUMBvYXx+UhfzsRU+0WdCBL2Y3xyI=";
+  };
+
+  postPatch = ''
+    patchShebangs --build troll/gjspack/bin/gjspack
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gjs
+    blueprint-compiler
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gjs
+    libadwaita
+    webkitgtk_6_0
+    gtksourceview5
+  ];
+
+  meta = {
+    description = "Playground for HTML/CSS/JavaScript";
+    homepage = "https://github.com/sonnyp/Playhouse";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "re.sonny.Playhouse";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
