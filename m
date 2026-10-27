From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsciter: drop
Date: Tue, 27 Oct 2026 22:43:39 +0000
Message-ID: <579827.patch.d7ed9ecdce47@nixpkgs.nixlore.dev>
In-Reply-To: <579827@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827/commits/d7ed9ecdce470e0a0aa0fd2e835b061b76ad289d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsciter/package.nix | 70 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/li/libsciter/package.nix

diff --git a/pkgs/by-name/li/libsciter/package.nix b/pkgs/by-name/li/libsciter/package.nix
deleted file mode 100644
index 8078be2151d8..000000000000
--- a/pkgs/by-name/li/libsciter/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  glib,
-  cairo,
-  libuuid,
-  pango,
-  gtk3,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-}:
-
-let
-  inherit (stdenv.targetPlatform) system;
-
-  src.x86_64-linux = {
-    urlPath = "x64";
-    sha256 = "a1682fbf55e004f1862d6ace31b5220121d20906bdbf308d0a9237b451e4db86";
-  };
-
-  src.aarch64-linux = {
-    urlPath = "arm64";
-    sha256 = "sha256-bqGPbvtOM8/A6acDbFJGGf4kzKo/4S/bWcH/XvxVySU=";
-  };
-
-in
-
-stdenv.mkDerivation {
-  pname = "libsciter";
-  version = "4.4.8.23-bis"; # Version specified in GitHub commit title
-
-  src = fetchurl {
-    url = "https://github.com/c-smile/sciter-sdk/raw/524a90ef7eab16575df9496f7e4c374bbd5fb1fe/bin.lnx/${src.${system}.urlPath}/libsciter-gtk.so";
-    inherit (src.${system}) sha256;
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    glib
-    cairo
-    libuuid
-    pango
-    gtk3
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -m755 -D $src $out/lib/libsciter-gtk.so
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://sciter.com";
-    description = "Embeddable HTML/CSS/JavaScript engine for modern UI development";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [ leixb ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7236d8ef5db9..c49a2f5bca6e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1567,6 +1567,7 @@ mapAliases {
   librest_1_0 = warnAlias "'librest_1_0' has been renamed to/replaced by 'librest'" librest; # Added 2026-05-30
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
+  libsciter = throw "'libsciter' has been removed as it was the unfree, binary-only Sciter engine used only by the deprecated Sciter build of 'rustdesk'"; # Added 2026-10-27
   libsForQt515 = throw "'libsForQt515' has been renamed to/replaced by 'libsForQt5'"; # Converted to throw 2025-10-27
   libsigcxx30 = throw "'libsigcxx30' has been renamed to 'libsigcxx_3_0'"; # Added 2026-09-05
   libsigcxx = throw "'libsigcxx' attribute has been removed from nixpkgs. Use a 'libsigcxx_*' attribute with an explicit ABI version instead."; # Added 2026-09-05
