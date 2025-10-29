From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gluon-firmware-selector: init at 0-unstable-2025-10-19
Date: Wed, 29 Oct 2025 15:45:43 +0000
Message-ID: <456755.patch.226bf97157f7@nixpkgs.nixlore.dev>
In-Reply-To: <456755@nixpkgs.nixlore.dev>
References: <456755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456755/commits/226bf97157f7582c6b7e3dc2d5b9d5103eb0c334
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../gl/gluon-firmware-selector/package.nix    | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gl/gluon-firmware-selector/package.nix

diff --git a/pkgs/by-name/gl/gluon-firmware-selector/package.nix b/pkgs/by-name/gl/gluon-firmware-selector/package.nix
new file mode 100644
index 000000000000..d2206306d20d
--- /dev/null
+++ b/pkgs/by-name/gl/gluon-firmware-selector/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gluon-firmware-selector";
+
+  version = "0-unstable-2025-10-19";
+
+  src = fetchFromGitHub {
+    owner = "freifunk-darmstadt";
+    repo = "gluon-firmware-selector";
+    rev = "91dfdb813cb08bfaaf62eb90ad2a61386d95cdbd";
+    sha256 = "sha256-9+mwaNq/M8wIrwUydQVIunZzledF+wTPJrwYOCf881s=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -r $src/*{.js,.html,.css,router.png} $out/share/${finalAttrs.pname}/
+    echo "VERSION=${finalAttrs.version}" > $out/share/${finalAttrs.pname}/version.txt
+    echo "REV=${finalAttrs.src.rev}" >> $out/share/${finalAttrs.pname}/version.txt
+  '';
+
+  meta = {
+    description = "Firmware selector for gluon router images";
+    homepage = "https://github.com/freifunk-darmstadt/gluon-firmware-selector";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    license = lib.licenses.agpl3Only;
+  };
+})
