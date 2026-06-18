From: "demic" <59309595+demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-authenticator: renamed to 'proton-authenticator-bin'
Date: Thu, 18 Jun 2026 13:29:03 +0000
Message-ID: <532981.patch.2da4cf880f35@nixpkgs.nixlore.dev>
In-Reply-To: <532981@nixpkgs.nixlore.dev>
References: <532981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532981/commits/2da4cf880f35425fc358021c131937a4c6a22b41
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/proton-authenticator-bin/package.nix   | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-authenticator-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-authenticator-bin/package.nix b/pkgs/by-name/pr/proton-authenticator-bin/package.nix
new file mode 100644
index 000000000000..0c003b6aa4fb
--- /dev/null
+++ b/pkgs/by-name/pr/proton-authenticator-bin/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  glib-networking,
+  wrapGAppsHook4,
+  webkitgtk_4_1,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "proton-authenticator";
+  version = "1.1.6";
+
+  src = fetchurl {
+    url = "https://proton.me/download/authenticator/linux/ProtonAuthenticator_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-jHtqBdGE9+Kz5sjPMrCDnHKX0NLscO5Dp4pYYE8L2iU=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 usr/bin/proton-authenticator $out/bin/${finalAttrs.meta.mainProgram}
+    cp -r usr/share $out
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    )
+  '';
+
+  meta = {
+    description = "Two-factor authentication manager with optional sync";
+    longDescription = ''
+      This package provides proton-authenticator as a pre-built binary.
+
+      Changed: proton-authenticator is now source-compiled by default.
+      Use this package (proton-authenticator-bin) if you prefer the pre-built binary
+      instead of building from source.
+    '';
+    homepage = "https://proton.me/authenticator";
+    license = lib.licenses.unfree; # source not yet published
+    maintainers = with lib.maintainers; [
+      felschr
+      pbek
+    ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "proton-authenticator";
+  };
+})
