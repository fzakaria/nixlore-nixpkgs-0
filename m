From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numnum: init at 0.2.2
Date: Mon, 10 Aug 2026 19:50:23 +0000
Message-ID: <551246.patch.18131511aa20@nixpkgs.nixlore.dev>
In-Reply-To: <551246@nixpkgs.nixlore.dev>
References: <551246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551246/commits/18131511aa2064f2bbb81fae641004ebe893b283
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numnum/package.nix | 101 +++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/nu/numnum/package.nix

diff --git a/pkgs/by-name/nu/numnum/package.nix b/pkgs/by-name/nu/numnum/package.nix
new file mode 100644
index 000000000000..a13a940e2f6e
--- /dev/null
+++ b/pkgs/by-name/nu/numnum/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  pandoc,
+  installShellFiles,
+  fontconfig,
+  freetype,
+  libgit2,
+  libxkbcommon,
+  sqlite,
+  vulkan-loader,
+  zlib,
+  stdenv,
+  wayland,
+  libx11,
+  libxcb,
+  nix-update-script,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "numnum";
+  version = "0.2.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rudrabhoj";
+    repo = "numnum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1+eWjFxfgytIPs04Kt3pQtv0n1NliMbJDsT8uedeLIA=";
+  };
+
+  cargoHash = "sha256-CByqjxinuEcuSBUnO4nolnReYBDMgQND8xIvCqjVdg8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    makeWrapper
+    pandoc
+    installShellFiles
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libgit2
+    libxkbcommon
+    sqlite
+    vulkan-loader
+    zlib
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    wayland
+    libx11
+    libxcb
+  ];
+
+  env = {
+    LIBGIT2_NO_VENDOR = true;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  postInstall = ''
+    install -Dm644 packaging/numnum.desktop -t $out/share/applications/
+    install -Dm644 assets/icons/numnum.svg $out/share/icons/hicolor/scalable/apps/numnum.svg
+
+    pandoc -s -f markdown -t man README.md -M title="NUMNUM" -M section="1" -o numnum.1
+    pandoc -s -f markdown -t man grammar_notes.md -M title="NUMNUM-GRAMMAR" -M section="7" -o numnum-grammar.7
+
+    installManPage numnum.1 numnum-grammar.7
+  '';
+
+  postFixup = lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/numnum \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          wayland
+          vulkan-loader
+          libxkbcommon
+          libx11
+          libxcb
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blazingly fast GPU rendered open source alternative to Numi. It is a notebook calculator that understands maths in plain english. Built with Rust and GPUI";
+    homepage = "https://github.com/rudrabhoj/numnum";
+    changelog = "https://github.com/rudrabhoj/numnum/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [ lnk3 ];
+    mainProgram = "numnum";
+  };
+})
