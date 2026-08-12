From: "Tiago Hierath" <tiagohierath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pictogrep: init at 0.4.2
Date: Wed, 12 Aug 2026 17:27:52 +0000
Message-ID: <551956.patch.6784e820d998@nixpkgs.nixlore.dev>
In-Reply-To: <551956@nixpkgs.nixlore.dev>
References: <551956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551956/commits/6784e820d99878eb196d3ee203dc8c8e39b2fa5c
X-GitHub-Login: tiagohierath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6)
---
 pkgs/by-name/pi/pictogrep/package.nix | 72 +++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pi/pictogrep/package.nix

diff --git a/pkgs/by-name/pi/pictogrep/package.nix b/pkgs/by-name/pi/pictogrep/package.nix
new file mode 100644
index 000000000000..0e80d3adee3d
--- /dev/null
+++ b/pkgs/by-name/pi/pictogrep/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildGoModule,
+  copyDesktopItems,
+  fetchFromGitHub,
+  makeDesktopItem,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pictogrep";
+  version = "0.4.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tiagohierath";
+    repo = "pictogrep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sheiEParjSb+P6LY1/p32umNztB2mMaZ1ESzdzKmZmg=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  postInstall = ''
+    install -Dm644 assets/pictogrep.png \
+      $out/share/icons/hicolor/512x512/apps/pictogrep.png
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pictogrep";
+      desktopName = "Pictogrep";
+      comment = finalAttrs.meta.description;
+      exec = "pictogrep";
+      icon = "pictogrep";
+      categories = [
+        "Graphics"
+        "Photography"
+      ];
+      keywords = [
+        "images"
+        "search"
+        "storyboard"
+      ];
+    })
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Find local pictures using natural-language descriptions";
+    homepage = "https://github.com/tiagohierath/pictogrep";
+    changelog = "https://github.com/tiagohierath/pictogrep/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tiagohierath ];
+    mainProgram = "pictogrep";
+    platforms = lib.platforms.linux;
+  };
+})
