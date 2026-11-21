From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkor: drop
Date: Sat, 21 Nov 2026 23:14:50 +0000
Message-ID: <591519.patch.88cca53fd37f@nixpkgs.nixlore.dev>
In-Reply-To: <591519@nixpkgs.nixlore.dev>
References: <591519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591519/commits/88cca53fd37fd31fb9b74b09b755c84fdbbd0add
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/falkor/package.nix | 53 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/fa/falkor/package.nix

diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
deleted file mode 100644
index 900257712a8d..000000000000
--- a/pkgs/by-name/fa/falkor/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  electron,
-  dpkg,
-  makeWrapper,
-  commandLineArgs ? "",
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "falkor";
-  version = "0.1.0";
-
-  src = fetchurl {
-    url = "https://github.com/Team-Falkor/falkor/releases/download/v0.1.0-alpha/Falkor.deb";
-    hash = "sha256-L1EBJ49+g7n6NtKs1BTBD30glL/K0SerL/k5Dl2SgqM=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    dpkg
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mv usr/share $out/share
-    mkdir -p $out/share/falkor
-    substituteInPlace $out/share/applications/falkor.desktop \
-      --replace-fail "/opt/Falkor/" ""
-    mv opt/Falkor/{resources,resources.pak,locales} $out/share/falkor
-
-    makeWrapper ${lib.getExe electron} $out/bin/falkor \
-      --argv0 "falkor" \
-      --add-flags "$out/share/falkor/resources/app.asar" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Electron-based gaming hub";
-    homepage = "https://github.com/Team-Falkor/falkor";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ icedborn ];
-    platforms = [ "x86_64-linux" ];
-    hydraPlatforms = [ ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    mainProgram = "falkor";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 93f990b455ce..5880831c4756 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -876,6 +876,7 @@ mapAliases {
   Fabric = fabric; # Added 2026-06-29
   fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   falcon = throw "'falcon' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-16
+  falkor = throw "'falkor' has been removed because upstream archived the project in July 2025 and its API servers are gone"; # Added 2026-11-21
   fancontrol-gui = throw "'fancontrol-gui' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   fancy-motd = throw "'fancy-motd' has been removed because upstream archived the project in September 2025."; # Added 2026-09-02
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
