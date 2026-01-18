From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfait: init at 1.2.1
Date: Sun, 18 Jan 2026 22:45:17 +0000
Message-ID: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
In-Reply-To: <481455@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455/commits/6ba2f8642bfd9026dce89a6341c3ef844600d0cd
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 98 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfait/package.nix

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
new file mode 100644
index 000000000000..6b3539ae995c
--- /dev/null
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  pkg-config,
+  aws-lc,
+  oniguruma,
+  zstd,
+  makeWrapper,
+  cacert,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  vulkan-loader,
+  dbus,
+  zenity,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cfait";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "trougnouf";
+    repo = "cfait";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y5O6+bsfoNC52+YTgptfH8Rv7IORN/m2MwzXh39ofXk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    aws-lc
+    oniguruma
+    zstd
+  ];
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
+  buildFeatures = [ "gui" ];
+
+  outputs = [
+    "out"
+    "gui"
+  ];
+
+  postInstall = ''
+    mkdir -p $gui/bin
+    mv $out/bin/cfait-gui $gui/bin/cfait-gui
+
+    install -Dm0644 assets/cfait.desktop -t $gui/share/applications
+    install -Dm0644 assets/cfait.svg -t $gui/share/icons/hicolor/scalable/apps
+  '';
+  # libs are required at runtime only for cfait-gui since they use dlopen
+  postFixup = ''
+    patchelf $gui/bin/cfait-gui --add-rpath "${
+      lib.makeLibraryPath [
+        # For winit
+        wayland
+        libx11
+        libxcursor
+        libxi
+        libxkbcommon
+        # For hardware acceleration
+        vulkan-loader
+        # For notifications (zenity is a fallback)
+        dbus
+      ]
+    }"
+    wrapProgram $gui/bin/cfait-gui \
+        --prefix PATH ":" ${lib.makeBinPath [ zenity ]}
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v(.+)"
+    ];
+  };
+
+  meta = {
+    description = "CalDAV task manager for power users";
+    homepage = "https://codeberg.org/trougnouf/cfait";
+    changelog = "https://codeberg.org/trougnouf/cfait/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
+    mainProgram = "cfait";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f763fffbec..ef08762bfb77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1750,6 +1750,8 @@ with pkgs;
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
 
+  cfait-gui = lib.addMetaAttrs { mainProgram = "cfait-gui"; } cfait.gui;
+
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
   aiovban-pyaudio = python3Packages.toPythonApplication python3Packages.aiovban-pyaudio;
