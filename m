From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karing: init at 1.2.5.880
Date: Mon, 20 Oct 2025 10:57:06 +0000
Message-ID: <453818.patch.325b39b5c4f4@nixpkgs.nixlore.dev>
In-Reply-To: <453818@nixpkgs.nixlore.dev>
References: <453818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453818/commits/325b39b5c4f471289411147405a8fcf3300d9344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karing/package.nix | 83 ++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ka/karing/package.nix

diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
new file mode 100644
index 000000000000..1033c35d0d62
--- /dev/null
+++ b/pkgs/by-name/ka/karing/package.nix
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
+  pname = "karing";
+  version = "1.2.5.880";
+
+  src = fetchurl {
+    url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
+    hash = "sha256-hnKnp2VIC9GxyoLxPC0xxbnhvhS68OUgKAGr3z0UbFU=";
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
+    ln --symbolic $out/share/karing/karing $out/bin/karing
+    ln --symbolic $out/share/karing/karingService $out/bin/karingService
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/KaringX/karing/releases/tag/v${finalAttrs.version}";
+    description = "Simple & Powerful proxy utility, Support routing rules for clash/sing-box";
+    homepage = "https://github.com/KaringX/karing";
+    license = with lib.licenses; [
+      gpl3Plus
+      unfree
+    ];
+    mainProgram = "karing";
+    maintainers = with lib.maintainers; [ qzylinra ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
