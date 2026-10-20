From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remanager: init at 1.7.4
Date: Tue, 20 Oct 2026 15:29:20 +0000
Message-ID: <576447.patch.57d6a6fe56c2@nixpkgs.nixlore.dev>
In-Reply-To: <576447@nixpkgs.nixlore.dev>
References: <576447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576447/commits/57d6a6fe56c2b8eeab9f48be10582857c2b1c448
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remanager/package.nix | 71 +++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/re/remanager/package.nix

diff --git a/pkgs/by-name/re/remanager/package.nix b/pkgs/by-name/re/remanager/package.nix
new file mode 100644
index 000000000000..5acb7d46105e
--- /dev/null
+++ b/pkgs/by-name/re/remanager/package.nix
@@ -0,0 +1,71 @@
+{
+  buildGoModule,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wails,
+  webkitgtk_4_1,
+}:
+buildGoModule (finalAttrs: {
+  pname = "remanager";
+  version = "1.7.4";
+  src = fetchFromGitHub {
+    owner = "rmitchellscott";
+    repo = "reManager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V52JaZ2a8TM0PkcVFqRYohX9Y0SLUHTLQu8+huvhAdE=";
+  };
+  vendorHash = "sha256-YC/Z9rn3DUZkuYHyDyOAmbugMFUx2sIWlrtMDyUXhUw=";
+
+  __structuredAttrs = true;
+
+  # buildGoModule is responsible for preparing the source, and building *just* the CLI
+  subPackages = [ "cmd/remanager" ];
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wails
+  ];
+
+  buildInputs = [ webkitgtk_4_1 ];
+
+  env = {
+    npmDeps = fetchNpmDeps {
+      src = "${finalAttrs.src}/frontend";
+      hash = "sha256-uxWpVL5ynuNu2PtPqgyvoCo7CMRbXSHKVlx/VVVfS3Q=";
+    };
+    npmRoot = "frontend";
+  };
+
+  desktopItems = [ "${finalAttrs.src}/flatpak/io.scottlabs.reManager.desktop" ];
+
+  # Build GUI in postBuild so it doesn't affect buildGoModule's buildPhase for the CLI
+  postBuild = ''
+    wails build -m -trimpath \
+      -tags webkit2_41 \
+      -ldflags "${lib.concatStringsSep " " finalAttrs.ldflags}" \
+      -o reManager
+  '';
+  # Ditto for postInstall
+  postInstall = ''
+    install -Dm 0755 build/bin/reManager $out/bin/reManager
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp assets/icon.svg $out/share/icons/hicolor/scalable/apps/io.scottlabs.reManager.svg
+  '';
+
+  meta = {
+    description = "Desktop app for managing mods on reMarkable tablets";
+    homepage = "https://remanager.io";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ Mop-u ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
