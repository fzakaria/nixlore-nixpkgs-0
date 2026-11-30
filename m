From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisky: drop
Date: Mon, 30 Nov 2026 04:21:56 +0000
Message-ID: <595370.patch.9d86f9c79a5f@nixpkgs.nixlore.dev>
In-Reply-To: <595370@nixpkgs.nixlore.dev>
References: <595370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595370/commits/9d86f9c79a5f0fe99294bffb6178c182f6226bbc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wh/whisky/package.nix | 40 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whisky/package.nix

diff --git a/pkgs/by-name/wh/whisky/package.nix b/pkgs/by-name/wh/whisky/package.nix
deleted file mode 100644
index e25fab3b1f78..000000000000
--- a/pkgs/by-name/wh/whisky/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchzip,
-  stdenvNoCC,
-  nix-update-script,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "whisky";
-  version = "2.3.5";
-
-  src = fetchzip {
-    extension = "zip";
-    name = "Whisky.app";
-    url = "https://github.com/IsaacMarovitz/Whisky/releases/download/v${finalAttrs.version}/Whisky.zip";
-    hash = "sha256-tETDj83dCZJdJCGpXyK6pdhwr70sYWCknBHybMAWHzU=";
-  };
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications"
-    cp -r *.app "$out/Applications"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Wine wrapper built with SwiftUI";
-    homepage = "https://getwhisky.app/";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ iivusly ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index faa7659b93bd..78550bd24baa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2967,6 +2967,7 @@ mapAliases {
   wg-access-server = throw "'wg-access-server' was removed as it was unmaintained within nixpkgs"; # Added 2026-11-14
   whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
+  whisky = throw "'whisky' has been removed as it was archived upstream and its Wine download is no longer available"; # Added 2026-11-30
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
