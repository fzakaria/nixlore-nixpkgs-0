From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openmono-nerd: init at 1.001
Date: Wed, 02 Dec 2026 21:23:16 +0000
Message-ID: <596814.patch.5cf89fcc11ab@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/5cf89fcc11ab99c6177910774804e30a0f192f41
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (openai/gpt-6.1-sol)
---
 pkgs/by-name/op/openmono-nerd/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/op/openmono-nerd/package.nix

diff --git a/pkgs/by-name/op/openmono-nerd/package.nix b/pkgs/by-name/op/openmono-nerd/package.nix
new file mode 100644
index 000000000000..9c871060ca14
--- /dev/null
+++ b/pkgs/by-name/op/openmono-nerd/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono-nerd";
+  version = "1.001";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoNerd-${finalAttrs.version}.zip";
+    hash = "sha256-HOQfwJ7BgCROzBwV0B2it1X+SRKMR5ZLiiPnYx3A5mc=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  postInstall = ''
+    install -Dm644 -t "$out/share/doc/${finalAttrs.pname}" OFL.txt NERD-FONTS.md
+    cp -r licenses "$out/share/doc/${finalAttrs.pname}/licenses"
+  '';
+
+  meta = {
+    description = "OpenMono font with single-cell Nerd Fonts icons for terminals";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      AND [
+        ofl
+        mit
+        bitstreamVera
+        cc-by-40
+        unlicense
+        asl20
+      ];
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
