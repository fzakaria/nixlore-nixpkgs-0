From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openmono-kinky: init at 1.001
Date: Wed, 02 Dec 2026 21:23:17 +0000
Message-ID: <596814.patch.96a6431ac183@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/96a6431ac183b0028c72d9c91e742e0d7e3c42b7
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (openai/gpt-6.1-sol)
---
 pkgs/by-name/op/openmono-kinky/package.nix | 43 ++++++++++++++++++++++
 pkgs/by-name/op/openmono-nerd/package.nix  |  3 ++
 pkgs/by-name/op/openmono/package.nix       |  3 ++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/op/openmono-kinky/package.nix

diff --git a/pkgs/by-name/op/openmono-kinky/package.nix b/pkgs/by-name/op/openmono-kinky/package.nix
new file mode 100644
index 000000000000..9b34b56bc566
--- /dev/null
+++ b/pkgs/by-name/op/openmono-kinky/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono-kinky";
+  version = "1.001";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoKinky-${finalAttrs.version}.zip";
+    hash = "sha256-sFRHL2l3DaDcaHwc+PfP/v/1cCXcESNc/uNlclV4p5Y=";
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
+    description = "OpenMono font family with eleven alternate letter shapes";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/openmono-nerd/package.nix b/pkgs/by-name/op/openmono-nerd/package.nix
index 9c871060ca14..55a0bce9613a 100644
--- a/pkgs/by-name/op/openmono-nerd/package.nix
+++ b/pkgs/by-name/op/openmono-nerd/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openmono-nerd";
   version = "1.001";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "webfont"
diff --git a/pkgs/by-name/op/openmono/package.nix b/pkgs/by-name/op/openmono/package.nix
index 409efb12fab7..c89aa599c105 100644
--- a/pkgs/by-name/op/openmono/package.nix
+++ b/pkgs/by-name/op/openmono/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openmono";
   version = "1.001";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "webfont"
