From: =?utf-8?q?Richard_Jel=C3=ADnek?= <11839880+that-richan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revue: init at 0.42.0
Date: Thu, 12 Nov 2026 13:02:40 +0000
Message-ID: <587188.patch.1cf2282ebd1d@nixpkgs.nixlore.dev>
In-Reply-To: <587188@nixpkgs.nixlore.dev>
References: <587188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587188/commits/1cf2282ebd1d2dcb850a18146d4412e141417f91
X-GitHub-Login: that-richan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native desktop app for reviewing pull requests on GitHub, Bitbucket Cloud and Forgejo.

https://revue.cleangame.dev

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/revue/package.nix | 113 ++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/re/revue/package.nix

diff --git a/pkgs/by-name/re/revue/package.nix b/pkgs/by-name/re/revue/package.nix
new file mode 100644
index 000000000000..61a3c9d438f8
--- /dev/null
+++ b/pkgs/by-name/re/revue/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  cmake,
+  clang,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+  wayland,
+  libxkbcommon,
+  libxcb,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  vulkan-loader,
+  libGL,
+  fontconfig,
+  freetype,
+  zstd,
+  git,
+}:
+
+let
+  # Loaded with dlopen at runtime by GPUI.
+  runtimeLibs = [
+    wayland
+    libxkbcommon
+    libxcb
+    libx11
+    libxcursor
+    libxrandr
+    libxi
+    vulkan-loader
+    libGL
+    fontconfig
+    freetype
+    zstd
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "revue";
+  version = "0.42.0";
+
+  src = fetchFromGitea {
+    domain = "forgejo.cleangame.dev";
+    owner = "thatrichan";
+    repo = "revue";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/6d7T1vxJFkOCdDOHrB3m9PNL6oxkqxquKSEgZxQx8w=";
+  };
+
+  cargoHash = "sha256-x+iUuFZDKTQpUGaQtdS01tV+0fhI3YeLlG6w0CykwNo=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    clang
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = runtimeLibs;
+
+  env.LIBCLANG_PATH = "${lib.getLib clang.cc}/lib";
+
+  # The tests drive the GUI.
+  doCheck = false;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "revue";
+      desktopName = "Revue";
+      comment = "Fast native code review";
+      exec = "revue %U";
+      icon = "revue";
+      categories = [ "Development" ];
+      startupWMClass = "revue";
+    })
+  ];
+
+  postInstall = ''
+    for n in 16 24 32 48 64 128 256 512 1024; do
+      install -Dm644 assets/icons/revue-$n.png $out/share/icons/hicolor/''${n}x''${n}/apps/revue.png
+    done
+  '';
+
+  # GPUI opens these with dlopen, and runs git for clones and checkouts.
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibs} $out/bin/revue
+    wrapProgram $out/bin/revue --suffix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native desktop app for reviewing pull requests on GitHub, Bitbucket Cloud and Forgejo";
+    homepage = "https://revue.cleangame.dev";
+    changelog = "https://forgejo.cleangame.dev/thatrichan/revue/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ that-richan ];
+    mainProgram = "revue";
+    platforms = lib.platforms.linux;
+  };
+})
