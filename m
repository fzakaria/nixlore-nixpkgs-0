From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httplz: remove
Date: Thu, 26 Mar 2026 10:04:44 +0000
Message-ID: <503697.patch.6b47eecf9133@nixpkgs.nixlore.dev>
In-Reply-To: <503697@nixpkgs.nixlore.dev>
References: <503697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503697/commits/6b47eecf9133b6052459abb47c2ebbc101451e8c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ht/httplz/package.nix | 54 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/ht/httplz/package.nix

diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
deleted file mode 100644
index 3527b5f3a167..000000000000
--- a/pkgs/by-name/ht/httplz/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-  installShellFiles,
-  makeWrapper,
-  pkg-config,
-  ronn,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "httplz";
-  version = "1.13.2";
-
-  src = fetchCrate {
-    inherit (finalAttrs) version;
-    pname = "https";
-    hash = "sha256-uxEMgSrcxMZD/3GQuH9S/oYtMUPzgMR61ZzLcb65zXU=";
-  };
-
-  cargoHash = "sha256-DXSHaiiIRdyrlX4UYPFD3aTAv65k3x/PU2VW047odH0=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-    pkg-config
-    ronn
-  ];
-
-  buildInputs = [ openssl ];
-
-  cargoBuildFlags = [
-    "--bin"
-    "httplz"
-  ];
-
-  postInstall = ''
-    sed -E 's/http(`| |\(|$)/httplz\1/g' http.md > httplz.1.ronn
-    RUBYOPT=-Eutf-8:utf-8 ronn --organization "http developers" -r httplz.1.ronn
-    installManPage httplz.1
-    wrapProgram $out/bin/httplz \
-      --prefix PATH : "${openssl}/bin"
-  '';
-
-  meta = {
-    description = "Basic http server for hosting a folder fast and simply";
-    mainProgram = "httplz";
-    homepage = "https://github.com/thecoshman/http";
-    changelog = "https://github.com/thecoshman/http/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.matthiasbeyer ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7286326cbf45..06f793f6b8d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -925,6 +925,7 @@ mapAliases {
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
+  httplz = throw "'httplz' has been removed as it was unmaintained upstream"; # Added 2026-04-25
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
   hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
