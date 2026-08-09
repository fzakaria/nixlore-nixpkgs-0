From: "Chlorine" <dev@chlo.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-bright: init at 5.528
Date: Sun, 09 Aug 2026 16:59:10 +0000
Message-ID: <550851.patch.454e7859397f@nixpkgs.nixlore.dev>
In-Reply-To: <550851@nixpkgs.nixlore.dev>
References: <550851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550851/commits/454e7859397f0149797af2d908e2367936be84e6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXGW Bright is a merged font of Ysabeau and LXGW WenKai. See
<https://github.com/lxgw/LxgwBright>.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/lx/lxgw-bright/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxgw-bright/package.nix

diff --git a/pkgs/by-name/lx/lxgw-bright/package.nix b/pkgs/by-name/lx/lxgw-bright/package.nix
new file mode 100644
index 000000000000..2b0fb562c4ac
--- /dev/null
+++ b/pkgs/by-name/lx/lxgw-bright/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  p7zip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lxgw-bright";
+  version = "5.528";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/lxgw/LxgwBright/releases/download/v${finalAttrs.version}/LXGWBright.7z";
+    hash = "sha256-pHa6liDc4Pu6dSL+V47VzHuhRRg2NhKvWD/gfqM5c+o=";
+  };
+
+  nativeBuildInputs = [ p7zip ];
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    7z x $src
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/fonts/truetype
+    find . -name "*.ttf" -exec install -m644 {} $out/share/fonts/truetype/ \;
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/lxgw/LxgwBright";
+    description = "A merged font of Ysabeau and LXGW WenKai.";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+  };
+})
