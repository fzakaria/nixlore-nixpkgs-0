From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clashmi: init at 1.0.12.162
Date: Mon, 03 Nov 2025 07:22:48 +0000
Message-ID: <458012.patch.a87bb5ad8dc8@nixpkgs.nixlore.dev>
In-Reply-To: <458012@nixpkgs.nixlore.dev>
References: <458012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458012/commits/a87bb5ad8dc8b0c50b8b3e8edf5bb378e5764d27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashmi/package.nix | 83 +++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/cl/clashmi/package.nix

diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
new file mode 100644
index 000000000000..e0c9616d9299
--- /dev/null
+++ b/pkgs/by-name/cl/clashmi/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  atk,
+  cairo,
+  curlMinimal,
+  fontconfig,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gtk3,
+  harfbuzz,
+  keybinder3,
+  libayatana-appindicator,
+  libepoxy,
+  libsecret,
+  pango,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clashmi";
+  version = "1.0.12.162";
+
+  src = fetchurl {
+    url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";
+    hash = "sha256-Nb37SAeOLGCixiXOqsVBzlRcQAM5U90RYLthBZlMb9c=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    atk
+    cairo
+    curlMinimal
+    fontconfig
+    gdk-pixbuf
+    glib
+    gobject-introspection
+    gtk3
+    harfbuzz
+    keybinder3
+    (lib.getLib stdenv.cc.cc)
+    libayatana-appindicator
+    libepoxy
+    libsecret
+    pango
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp --recursive usr $out
+    mkdir $out/bin
+    ln --symbolic $out/share/clashmi/clashmi $out/bin/clashmi
+    ln --symbolic $out/share/clashmi/clashmiService $out/bin/clashmiService
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/KaringX/clashmi/releases/tag/v${finalAttrs.version}";
+    description = "mihomo (clash.meta) graphical user interface based on Flutter";
+    homepage = "https://github.com/KaringX/clashmi";
+    license = with lib.licenses; [
+      gpl3Plus
+      unfree
+    ];
+    mainProgram = "clashmi";
+    maintainers = with lib.maintainers; [ qzylinra ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
