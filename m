From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tydra: drop
Date: Tue, 03 Nov 2026 23:46:43 +0000
Message-ID: <582893.patch.e32340c418cc@nixpkgs.nixlore.dev>
In-Reply-To: <582893@nixpkgs.nixlore.dev>
References: <582893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582893/commits/e32340c418cc691bc38a17a2e51b3aca88b64a8e
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/Mange/tydra) was archived
August 25 2022 and it has a notice stating that it has been "officially
abandoned due to lack of use".
---
 pkgs/by-name/ty/tydra/package.nix | 39 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ty/tydra/package.nix

diff --git a/pkgs/by-name/ty/tydra/package.nix b/pkgs/by-name/ty/tydra/package.nix
deleted file mode 100644
index f85c4d096df8..000000000000
--- a/pkgs/by-name/ty/tydra/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "tydra";
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "Mange";
-    repo = "tydra";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bH/W54b7UHdkbgLXAd+l5I6UAKjWDMW+I5mfwT4yEEY=";
-  };
-
-  cargoHash = "sha256-sFNrpddhsqxy7HtCXV78oacyNzrTeM0rUcL7qgeJTcM=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installManPage doc/{tydra.1,tydra-actions.5}
-
-    $out/bin/tydra --generate-completions bash > tydra.bash
-    $out/bin/tydra --generate-completions fish > tydra.fish
-    $out/bin/tydra --generate-completions zsh > _tydra
-
-    installShellCompletion tydra.{bash,fish} _tydra
-  '';
-
-  meta = {
-    description = "Shortcut menu-based task runner, inspired by Emacs Hydra";
-    homepage = "https://github.com/Mange/tydra";
-    license = lib.licenses.mit;
-    mainProgram = "tydra";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3dc5ade6ae..e203557dc305 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2752,6 +2752,7 @@ mapAliases {
   turses = throw "'turses' has been removed because it was archived upstream on 2025-01-11"; # Added 2026-10-08
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
+  tydra = throw "'tydra' has been removed as it is abandoned and archived upstream"; # Added 2026-11-03
   typescript-go = throw "'typescript-go' has been renamed to/replaced by 'typescript'"; # Added 2026-09-08
   typewriter = throw "'typewriter' has been removed because upstream has stopped maintaining it, the developer recommends using 'typesetter'";
   typodermic-free-fonts = throw "'typodermic-free-fonts' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
