From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage-webui: drop
Date: Tue, 23 Jun 2026 02:48:06 +0000
Message-ID: <534446.patch.1d7a8283eefd@nixpkgs.nixlore.dev>
In-Reply-To: <534446@nixpkgs.nixlore.dev>
References: <534446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534446/commits/1d7a8283eefd955657392db2ddd824b36460b0b3
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hasn't been updated or had a release in 9 months and depends on an EOL
version of pnpm (v9).
---
 pkgs/by-name/ga/garage-webui/package.nix | 75 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/ga/garage-webui/package.nix

diff --git a/pkgs/by-name/ga/garage-webui/package.nix b/pkgs/by-name/ga/garage-webui/package.nix
deleted file mode 100644
index a0d4b336b0ec..000000000000
--- a/pkgs/by-name/ga/garage-webui/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildGoModule,
-  nodejs,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "garage-webui";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "khairul169";
-    repo = "garage-webui";
-    tag = finalAttrs.version;
-    hash = "sha256-bqUAhZBSQkWZ1QsgPslEUDwt8NOg25Os0NGlPoyjPL4=";
-  };
-
-  frontend = stdenv.mkDerivation (finalAttrs': {
-    pname = "${finalAttrs.pname}-frontend";
-    inherit (finalAttrs) version src;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_9
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs') pname version src;
-      pnpm = pnpm_9;
-      fetcherVersion = 3;
-      hash = "sha256-z/Y9q/SE2c/KYzIOAfATlprjr6NjmmUHQB+ZbO39OK4=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm run build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -r dist $out/
-      runHook postInstall
-    '';
-  });
-
-  preBuild = ''
-    cp -r ${finalAttrs.frontend} ./ui/dist
-  '';
-
-  modRoot = "./backend";
-  tags = [ "prod" ];
-  env.CGO_ENABLED = 0;
-  vendorHash = "sha256-7z6r6w/SbBlYYHMxm11xFl/QEYZc2KebnOJZRgYRUYk=";
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Simple admin web UI for Garage";
-    homepage = "https://github.com/khairul169/garage-webui";
-    changelog = "https://github.com/khairul169/garage-webui/releases/tag/${finalAttrs.version}";
-    mainProgram = "garage-webui";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ griffi-gh ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b31726dc2518..221ffe735461 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -860,6 +860,7 @@ mapAliases {
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   gamehub = throw "'gamehub' has been removed as it was archived upstream and depended on webkitgtk 4.0"; # Added 2026-06-07
   gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
+  garage-webui = throw "'garage-webui' has been removed as it is unmaintained upstream"; # Added 2026-06-23
   garage_0_8 = throw "'garage_0_8' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_8_7 = throw "'garage_0_8_7' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_9 = throw "'garage_0_9' has been removed as it is unmaintained upstream"; # Added 2025-09-16
