From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbedit: init at 15.5.3
Date: Mon, 20 Oct 2025 08:41:11 +0000
Message-ID: <453787.patch.151fad6afc06@nixpkgs.nixlore.dev>
In-Reply-To: <453787@nixpkgs.nixlore.dev>
References: <453787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453787/commits/151fad6afc0646b934e713b9c79aa40977d22059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 035d05ea35a67212d491d9741808e46b25a795ec)
---
 pkgs/by-name/bb/bbedit/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/bb/bbedit/package.nix

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
new file mode 100644
index 000000000000..7537b198f9f9
--- /dev/null
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bbedit";
+  version = "15.5.3";
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/BBSW-download/BBEdit_${finalAttrs.version}.dmg";
+    hash = "sha256-8TSn0+mbvv+55Jh1VCvTfl+rNSzG9TjlQq5vA71wVmw=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -r *.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Powerful and full-featured professional HTML and text editor for macOS";
+    homepage = "https://www.barebones.com/products/bbedit/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
