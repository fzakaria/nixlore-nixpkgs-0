From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenspect: init at 1.0.2
Date: Sun, 19 Oct 2025 19:00:32 +0000
Message-ID: <453585.patch.b2155863011a@nixpkgs.nixlore.dev>
In-Reply-To: <453585@nixpkgs.nixlore.dev>
References: <453585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453585/commits/b2155863011ace4c0f3960509f98e45a34b67fde
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenspect/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/le/lenspect/package.nix

diff --git a/pkgs/by-name/le/lenspect/package.nix b/pkgs/by-name/le/lenspect/package.nix
new file mode 100644
index 000000000000..acc99aadfbd5
--- /dev/null
+++ b/pkgs/by-name/le/lenspect/package.nix
@@ -0,0 +1,65 @@
+{
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gobject-introspection,
+  lib,
+  libadwaita,
+  libsecret,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3Packages,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lenspect";
+  version = "1.0.2";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "vmkspv";
+    repo = "lenspect";
+    tag = "v${version}";
+    hash = "sha256-R3Y1t4qEXY7zuYZENzwiAoW1fDEN/YiatnFLPUOeRUE=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    libsecret
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight security threat scanner intended to make malware detection more accessible and efficient";
+    homepage = "https://github.com/vmkspv/lenspect";
+    changelog = "https://github.com/vmkspv/lenspect/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ RoGreat ];
+    mainProgram = "lenspect";
+    platforms = lib.platforms.linux;
+  };
+}
