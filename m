From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfait: init at 0.4.9
Date: Sun, 15 Feb 2026 03:11:13 +0000
Message-ID: <490556.patch.4e052beb3718@nixpkgs.nixlore.dev>
In-Reply-To: <490556@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556/commits/4e052beb371872fc74f4a3a088bd5b3b56c26740
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 92 +++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfait/package.nix

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
new file mode 100644
index 000000000000..4cf324e2b59c
--- /dev/null
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  openssl,
+  sqlite,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  makeWrapper,
+  testers,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cfait";
+  version = "0.4.9";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "trougnouf";
+    repo = "cfait";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7cbJ5HEkGhjIOnIeBEasa5TVurXcSLuOB3rOMLFd+os=";
+  };
+
+  cargoHash = "sha256-2P9ybgIIvG7oaVOkvPaWNYyIMfa9PFlJbnLaGe4IYjc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxrandr
+    libxi
+  ];
+
+  buildFeatures = [ "gui" ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "cfait"
+    "--bin"
+    "gui"
+  ];
+
+  postInstall = ''
+    mv $out/bin/gui $out/bin/cfait-gui
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/cfait-gui \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libxkbcommon
+          wayland
+          libx11
+          libxcursor
+          libxrandr
+          libxi
+        ]
+      }"
+  '';
+
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "A powerful, fast and elegant task manager (CalDAV and local, GUI, TUI, and Android clients)";
+    homepage = "https://codeberg.org/trougnouf/cfait";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ repparw ];
+    mainProgram = "cfait";
+  };
+})
