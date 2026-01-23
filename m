From: "saltrocks" <123449653+saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darkmx: init at 1.42
Date: Fri, 23 Jan 2026 14:25:31 +0000
Message-ID: <483088.patch.aff7e17033f0@nixpkgs.nixlore.dev>
In-Reply-To: <483088@nixpkgs.nixlore.dev>
References: <483088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483088/commits/aff7e17033f09aa181a1571ba96c84f2ce152f9d
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkmx/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/da/darkmx/package.nix

diff --git a/pkgs/by-name/da/darkmx/package.nix b/pkgs/by-name/da/darkmx/package.nix
new file mode 100644
index 000000000000..fc852d34c2d2
--- /dev/null
+++ b/pkgs/by-name/da/darkmx/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+
+  autoPatchelfHook,
+  wrapGAppsHook3,
+
+  dbus-glib,
+  gtk3,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "darkmx";
+  version = "1.42";
+
+  src = fetchurl {
+    url = "https://download.darkmx.app/darkmx-${finalAttrs.version}-linux64.tar.gz";
+    hash = "sha256-dghRD0jfMon20WRJzPLmK3JNb4BYgmvPEsTGLH77AM4=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    gtk3
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0755 darkmx -t $out/bin
+    install -D -m 0444 darkmx.desktop -t $out/share/applications
+    install -D -m 0444 darkmx.png -t $out/share/icons/hicolor/48x48/apps
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Decentralized communication app that utilizes Tor hidden services to allow you to easily have an anonymous, reliable, and censorship-resistant presence on the internet";
+    homepage = "https://darkmx.app/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "darkmx";
+    maintainers = with lib.maintainers; [ saltrocks ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
