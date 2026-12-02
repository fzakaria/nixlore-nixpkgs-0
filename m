From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openmono: init at 1.001
Date: Wed, 02 Dec 2026 21:23:15 +0000
Message-ID: <596814.patch.bbda6cc04355@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/bbda6cc04355e44ff8dd5f85e1b1c1038fd07569
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (openai/gpt-6.1-sol)
---
 pkgs/by-name/op/openmono/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/openmono/package.nix

diff --git a/pkgs/by-name/op/openmono/package.nix b/pkgs/by-name/op/openmono/package.nix
new file mode 100644
index 000000000000..409efb12fab7
--- /dev/null
+++ b/pkgs/by-name/op/openmono/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono";
+  version = "1.001";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMono-${finalAttrs.version}.zip";
+    hash = "sha256-lDK1CMseeoOSYmFuaWfFjNr88Y0e9tukbRGsNpVjdHc=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  postInstall = ''
+    install -Dm644 OFL.txt "$out/share/doc/${finalAttrs.pname}/OFL.txt"
+  '';
+
+  meta = {
+    description = "Monospace font family for code and terminals with ligatures, nine weights and five widths";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
