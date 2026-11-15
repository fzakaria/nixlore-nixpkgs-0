From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apfel-llm: drop
Date: Sun, 15 Nov 2026 14:57:03 +0000
Message-ID: <588623.patch.5a2053b5896f@nixpkgs.nixlore.dev>
In-Reply-To: <588623@nixpkgs.nixlore.dev>
References: <588623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588623/commits/5a2053b5896f0f3e94c159ce2005e06fd0f68583
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original commit:
Assisted-by: Claude Code (Claude Opus 5.5)

Updated alias message:
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 maintainers/maintainer-list.nix       |  6 ---
 pkgs/by-name/ap/apfel-llm/package.nix | 54 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/ap/apfel-llm/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 670050cf008c..e458ca8c7a6e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2590,12 +2590,6 @@
     githubId = 3965744;
     name = "Arthur Lee";
   };
-  arthurficial = {
-    email = "arti.ficial@fullstackoptimization.com";
-    github = "Arthur-Ficial";
-    githubId = 258112064;
-    name = "Arthur Ficial";
-  };
   arthurteisseire = {
     email = "arthurteisseire33@gmail.com";
     github = "arthurteisseire";
diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
deleted file mode 100644
index 17fcd2c60a65..000000000000
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "apfel-llm";
-  version = "1.10.0";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  # Building from source requires swift 6.3.0 while nixpkgs only has 5.10.1
-  src = fetchurl {
-    url = "https://github.com/Arthur-Ficial/apfel/releases/download/v${finalAttrs.version}/apfel-${finalAttrs.version}-arm64-macos.tar.gz";
-    hash = "sha256-0tNOw888GGKVNVHUaL3Pzbu/f0YAz0tMhhKKkdvNOzo=";
-  };
-
-  sourceRoot = ".";
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp apfel $out/bin/
-    chmod +x $out/bin/apfel
-
-    runHook postInstall
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Local Apple Intelligence LLM CLI and server";
-    homepage = "https://github.com/Arthur-Ficial/apfel";
-    changelog = "https://github.com/Arthur-Ficial/apfel/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arthurficial ];
-    platforms = [ "aarch64-darwin" ];
-    mainProgram = "apfel";
-    sourceProvenance = [
-      lib.sourceTypes.binaryNativeCode
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 441350b2f8c7..447ea7b60cb1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -336,6 +336,7 @@ mapAliases {
   apacheKafka_3_8 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2025-09-27
   apacheKafka_3_9 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2026-07-07
   apacheKafka_4_0 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2026-07-07
+  apfel-llm = throw "'apfel-llm' has been removed as it is unmaintained upstream."; # Added 2026-11-16
   apmplanner2 = throw "'apmplanner2' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   apparmor-teardown = warnAlias "'apparmor-teardown' has been replaced by 'apparmor-init', which more closely follows intended teardown procedures." apparmor-init; # Added 2026-07-14
   apple-sdk_11 = throw "apple-sdk_11 was removed as Nixpkgs no longer supports macOS 11; see the 25.11 release notes"; # Added 2025-05-10
