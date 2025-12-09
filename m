From: "Ricky Lopez" <ricky.lopez@flyzipline.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksnip-bin: init at 1.10.1
Date: Tue, 09 Dec 2025 00:44:02 +0000
Message-ID: <469134.patch.416e8da17376@nixpkgs.nixlore.dev>
In-Reply-To: <469134@nixpkgs.nixlore.dev>
References: <469134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469134/commits/416e8da17376e5794fdf12e56f29459b53bdd6fb
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksnip-bin/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ks/ksnip-bin/package.nix

diff --git a/pkgs/by-name/ks/ksnip-bin/package.nix b/pkgs/by-name/ks/ksnip-bin/package.nix
new file mode 100644
index 000000000000..40a47bc12f31
--- /dev/null
+++ b/pkgs/by-name/ks/ksnip-bin/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ksnip-bin";
+  version = "1.10.1";
+
+  src = fetchurl {
+    url = "https://github.com/ksnip/ksnip/releases/download/v${finalAttrs.version}/ksnip-${finalAttrs.version}.dmg";
+    hash = "sha256-oCk2SVHgN38+Ylp69wMT0SZhRaYhhejhJyhrVWSxHgg=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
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
+  meta = with lib; {
+    description = "ksnip the cross-platform screenshot and annotation tool";
+    homepage = "https://github.com/ksnip/ksnip";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ rickyelopez ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
