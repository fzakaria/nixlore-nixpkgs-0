From: "Shun Ueda" <me@shu.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmux: init at 0.60.0
Date: Tue, 24 Feb 2026 02:57:14 +0000
Message-ID: <493537.patch.32340a852240@nixpkgs.nixlore.dev>
In-Reply-To: <493537@nixpkgs.nixlore.dev>
References: <493537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493537/commits/32340a8522404279b28091426558d2d06a2058fc
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmux/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmux/package.nix

diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
new file mode 100644
index 000000000000..89b0d818c8e0
--- /dev/null
+++ b/pkgs/by-name/cm/cmux/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  undmg,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cmux";
+  version = "0.60.0";
+
+  src = fetchurl {
+    url = "https://github.com/manaflow-ai/cmux/releases/download/v${finalAttrs.version}/cmux-macos.dmg";
+    hash = "sha256-aIy/4dJSE7kl3VH1OpdtU1fqToac+LeLx/5qZF8CpbY=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ghostty-based macOS terminal with vertical tabs and notifications for AI coding agents";
+    homepage = "https://www.cmux.dev";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ shunueda ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
