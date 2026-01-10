From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-desktop: init at 1.1.12
Date: Sat, 10 Jan 2026 22:52:45 +0000
Message-ID: <478846.patch.2f7d41c51088@nixpkgs.nixlore.dev>
In-Reply-To: <478846@nixpkgs.nixlore.dev>
References: <478846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478846/commits/2f7d41c51088a313009236ddbc621f19ab7c9b81
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 99 ++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/op/opencode-desktop/package.nix

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
new file mode 100644
index 000000000000..6e901718edca
--- /dev/null
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  undmg,
+  gtk3,
+  gdk-pixbuf,
+  cairo,
+  glib,
+  webkitgtk_4_1,
+  libsoup_3,
+}:
+
+let
+  version = "1.1.12";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/anomalyco/opencode/releases/download/v${version}/opencode-desktop-linux-amd64.deb";
+      hash = "sha256-ukigCzeRLPHAgmwHrTnndrEXhFFcpgzquevOwI52rZI=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/anomalyco/opencode/releases/download/v${version}/opencode-desktop-linux-arm64.deb";
+      hash = "sha256-4PpkLqCQcPzV+ixClRBDZxbfUFmbVp+RX+yLxBgs8M4=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/anomalyco/opencode/releases/download/v${version}/opencode-desktop-darwin-x64.dmg";
+      hash = "sha256-UcgjCYPQHAkZIitxX0EjNjFoLdi10WggxzYcoRb9HFc=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/anomalyco/opencode/releases/download/v${version}/opencode-desktop-darwin-aarch64.dmg";
+      hash = "sha256-eXFYh40/daFIr91v8wcI3/1ZJ0IIin+/4bxXZ+beWi8=";
+    };
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencode-desktop";
+  inherit version;
+
+  src = fetchurl sources.${stdenv.hostPlatform.system};
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      dpkg
+      autoPatchelfHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      undmg
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    gdk-pixbuf
+    cairo
+    glib
+    webkitgtk_4_1
+    libsoup_3
+    stdenv.cc.cc.lib # for libgcc_s
+  ];
+
+  unpackPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        undmg $src
+      ''
+    else
+      ''
+        dpkg-deb -x $src .
+      '';
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+        mkdir -p $out/Applications
+        cp -r *.app $out/Applications/
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+        mkdir -p $out
+        cp -r usr/* $out/
+        runHook postInstall
+      '';
+
+  meta = {
+    description = "Desktop interface for the open source coding agent";
+    homepage = "https://opencode.ai";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    platforms = lib.attrNames sources;
+    mainProgram = "OpenCode";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
