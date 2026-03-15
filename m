From: "kemal" <97kemalozturk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] framework-control: init at 0.5.2
Date: Sun, 15 Mar 2026 04:29:15 +0000
Message-ID: <499988.patch.36f1458f9ba2@nixpkgs.nixlore.dev>
In-Reply-To: <499988@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988/commits/36f1458f9ba248d255a1a2b42a784361ab6fd7ee
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/fr/framework-control/package.nix

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
new file mode 100644
index 000000000000..4c6049efe451
--- /dev/null
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  rustPlatform,
+  nodejs,
+  npmHooks,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  makeDesktopItem,
+  copyDesktopItems,
+  controlPort ? 30912,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "framework-control";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ozturkkl";
+    repo = "framework-control";
+    tag = finalAttrs.version;
+    hash = "sha256-2+4RxEDtLf7pnAI35Dykx38JDhZykjNZ+mihBhX0yyI=";
+  };
+
+  cargoHash = "sha256-fAx3scGTWIkkqqTmzpxp4Z4LxKxVjED5x9qikJpCGf4=";
+
+  cargoRoot = "service";
+  buildAndTestSubdir = "service";
+
+  npmRoot = "web";
+
+  npmDeps = fetchNpmDeps {
+    name = "framework-control-npm-deps";
+    src = "${finalAttrs.src}/web";
+    hash = "sha256-ZTvYT5x+7X3+PfBxaR6YzRlTKH1DBvwlxC281Srq2Og=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "framework-control";
+      desktopName = "Framework Control";
+      comment = "Lightweight control surface for Framework laptops";
+      exec = "xdg-open http://127.0.0.1:${toString controlPort}";
+      icon = "framework-control";
+      terminal = false;
+      categories = [
+        "Utility"
+        "System"
+      ];
+      startupNotify = true;
+    })
+  ];
+
+  FRAMEWORK_CONTROL_PORT = controlPort;
+
+  preBuild = ''
+    pushd web
+    npm run build
+    popd
+  '';
+
+  buildFeatures = [ "embed-ui" ];
+
+  postInstall = ''
+    mv $out/bin/framework-control-service $out/bin/framework-control
+
+    install -Dm644 web/public/assets/logo.png \
+      $out/share/icons/hicolor/256x256/apps/framework-control.png
+  '';
+
+  meta = {
+    description = "Lightweight control surface for Framework laptops";
+    homepage = "https://github.com/ozturkkl/framework-control";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ozturkkl ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "framework-control";
+  };
+})
