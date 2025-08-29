From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cfait: init at 0.4.9
Date: Fri, 29 Aug 2025 23:10:16 +0000
Message-ID: <438423.patch.a931c0409fa6@nixpkgs.nixlore.dev>
In-Reply-To: <438423@nixpkgs.nixlore.dev>
References: <438423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438423/commits/a931c0409fa60527f107e226fbe420566b026748
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 83 +++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfait/package.nix

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
new file mode 100644
index 000000000000..9c67ef8bbf5d
--- /dev/null
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -0,0 +1,83 @@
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
+  libXi,
+  makeWrapper,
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
+    libXi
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
+          libXi
+        ]
+      }"
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "A powerful, fast and elegant task manager (CalDAV and local, GUI, TUI, and Android clients)";
+    homepage = "https://codeberg.org/trougnouf/cfait";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "cfait";
+  };
+})
