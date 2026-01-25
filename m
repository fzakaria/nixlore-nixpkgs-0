From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] karing: drop
Date: Sun, 25 Jan 2026 05:48:55 +0000
Message-ID: <483561.patch.ddb2b3a2c098@nixpkgs.nixlore.dev>
In-Reply-To: <483561@nixpkgs.nixlore.dev>
References: <483561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483561/commits/ddb2b3a2c098de471d14d460d107a8f090b51a74
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karing/package.nix | 83 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/ka/karing/package.nix

diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
deleted file mode 100644
index 5d88cde4a858..000000000000
--- a/pkgs/by-name/ka/karing/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  dpkg,
-  atk,
-  cairo,
-  curlMinimal,
-  fontconfig,
-  gdk-pixbuf,
-  glib,
-  gobject-introspection,
-  gtk3,
-  harfbuzz,
-  keybinder3,
-  libayatana-appindicator,
-  libepoxy,
-  libsecret,
-  pango,
-  zlib,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "karing";
-  version = "1.2.12.1505";
-
-  src = fetchurl {
-    url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-Kli4aNupnNiWqFXo2su/M7emZvsTODlsj9psZyGc7/Q=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-  ];
-
-  buildInputs = [
-    atk
-    cairo
-    curlMinimal
-    fontconfig
-    gdk-pixbuf
-    glib
-    gobject-introspection
-    gtk3
-    harfbuzz
-    keybinder3
-    (lib.getLib stdenv.cc.cc)
-    libayatana-appindicator
-    libepoxy
-    libsecret
-    pango
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cp --recursive usr $out
-    mkdir $out/bin
-    ln --symbolic $out/share/karing/karing $out/bin/karing
-    ln --symbolic $out/share/karing/karingService $out/bin/karingService
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/KaringX/karing/releases/tag/v${finalAttrs.version}";
-    description = "Simple & Powerful proxy utility, Support routing rules for clash/sing-box";
-    homepage = "https://github.com/KaringX/karing";
-    license = with lib.licenses; [
-      gpl3Plus
-      unfree
-    ];
-    mainProgram = "karing";
-    maintainers = with lib.maintainers; [ qzylinra ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d5b73eb9e32..10c6e2789f59 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -895,6 +895,7 @@ mapAliases {
   kanidmWithSecretProvisioning_1_5 = throw "'kanidmWithSecretProvisioning_1_5' has been removed as it has reached end of life"; # Added 2026-01-29
   kanidmWithSecretProvisioning_1_6 = throw "'kanidmWithSecretProvisioning_1_6' has been removed as it has reached end of life"; # Added 2026-01-29
   kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
+  karing = throw "'karing' has been removed, as it is unmaintained"; # Added 2026-01-31
   kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
   keepkey_agent = throw "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'"; # Converted to throw 2025-10-27
