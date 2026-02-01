From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] clashmi: drop
Date: Sun, 01 Feb 2026 07:41:05 +0000
Message-ID: <485860.patch.9843a75b7f61@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/9843a75b7f61b931fe76800d2b8e6333cdf6c0fb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashmi/package.nix | 83 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/cl/clashmi/package.nix

diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
deleted file mode 100644
index dfb5d0a28d68..000000000000
--- a/pkgs/by-name/cl/clashmi/package.nix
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
-  pname = "clashmi";
-  version = "1.0.16.204";
-
-  src = fetchurl {
-    url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-IOCrk4dl9BYf8rzhgXmRAaFP4pzsJMx6i2zTg/NpOCQ=";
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
-    ln --symbolic $out/share/clashmi/clashmi $out/bin/clashmi
-    ln --symbolic $out/share/clashmi/clashmiService $out/bin/clashmiService
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/KaringX/clashmi/releases/tag/v${finalAttrs.version}";
-    description = "mihomo (clash.meta) graphical user interface based on Flutter";
-    homepage = "https://github.com/KaringX/clashmi";
-    license = with lib.licenses; [
-      gpl3Plus
-      unfree
-    ];
-    mainProgram = "clashmi";
-    maintainers = with lib.maintainers; [ qzylinra ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cf4b96f94230..7839ee96c8c6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -471,6 +471,7 @@ mapAliases {
   clang_15 = throw "clang_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   clang_16 = throw "clang_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clang_17 = throw "clang_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  clashmi = throw "'clashmi' has been removed, as it is unmaintained"; # Added 2026-01-31
   clasp = throw "'clasp' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
