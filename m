From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavelog: drop
Date: Fri, 20 Nov 2026 17:45:18 +0000
Message-ID: <590937.patch.87754b508d1d@nixpkgs.nixlore.dev>
In-Reply-To: <590937@nixpkgs.nixlore.dev>
References: <590937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590937/commits/87754b508d1deb2cee84c5bee60e8b547bb1335d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wa/wavelog/package.nix | 40 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wavelog/package.nix

diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
deleted file mode 100644
index 12f270fe02d4..000000000000
--- a/pkgs/by-name/wa/wavelog/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  nix-update-script,
-  php,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "wavelog";
-  version = "3.2.5";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "wavelog";
-    repo = "wavelog";
-    tag = finalAttrs.version;
-    hash = "sha256-sKwr19crQgl7CzMGhAv3bW1mWOXtwfOeKwyLD0fl8Uw=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    cp -R . $out
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Webbased Amateur Radio Logging Software";
-    homepage = "https://www.wavelog.org";
-    downloadPage = "https://github.com/wavelog/wavelog";
-    changelog = "https://github.com/wavelog/wavelog/releases/tag/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    platforms = php.meta.platforms;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index caa5d8f08f8c..194476db8e5a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2916,6 +2916,7 @@ mapAliases {
   wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
   wasynth = throw "'wasynth' has been removed as it was discontinued upstream."; # Added 2026-09-04
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
+  wavelog = throw "'wavelog' has been removed due to lack of module, rendering the package useless"; # Added 2026-11-20
   waveterm = throw "'waveterm' has been removed due to EOL Electron and lack of maintainers in nixpkgs"; # Added 2026-09-17
   wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   wayprompt = throw "wayprompt has been removed because it failed to build and lack of upstream maintenance"; # Added 2026-11-14
