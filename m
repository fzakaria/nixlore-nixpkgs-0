From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-authenticator: init at 1.0.0
Date: Thu, 31 Jul 2025 18:01:15 +0000
Message-ID: <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
In-Reply-To: <429909@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909/commits/88ec70018bd1b79ca40dd0d35f25021b36cb476f
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/proton-authenticator/package.nix       | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-authenticator/package.nix

diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
new file mode 100644
index 000000000000..fae6ac5f2bd2
--- /dev/null
+++ b/pkgs/by-name/pr/proton-authenticator/package.nix
@@ -0,0 +1,55 @@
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
+  pname = "proton-authenticator";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://proton.me/download/authenticator/linux/ProtonAuthenticator_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-Ri6U7tuQa5nde4vjagQKffWgGXbZtANNmeph1X6PFuM=";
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
+    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Two-factor authentication manager with optional sync";
+    homepage = "https://proton.me/authenticator";
+    license = lib.licenses.unfree; # source not yet published
+    maintainers = with lib.maintainers; [ felschr ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "proton-authenticator";
+  };
+})
