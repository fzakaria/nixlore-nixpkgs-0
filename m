From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-25.05] jocalsend: init at 1.6.1803"
Date: Tue, 25 Nov 2025 17:43:45 +0000
Message-ID: <465003.patch.8a8f82fa7243@nixpkgs.nixlore.dev>
In-Reply-To: <465003@nixpkgs.nixlore.dev>
References: <465003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465003/commits/8a8f82fa7243c41d2cfa9d62ca653a06c94f7e60
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jocalsend/package.nix | 39 ---------------------------
 1 file changed, 39 deletions(-)
 delete mode 100644 pkgs/by-name/jo/jocalsend/package.nix

diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
deleted file mode 100644
index 5ab082ac736e..000000000000
--- a/pkgs/by-name/jo/jocalsend/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  fetchFromGitea,
-  rustPlatform,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "jocalsend";
-  version = "1.6.1803";
-
-  src = fetchFromGitea {
-    domain = "git.kittencollective.com";
-    owner = "nebkor";
-    repo = "joecalsend";
-    tag = finalAttrs.version;
-    hash = "sha256-nrXUZb4Yi1ttEltzqKUnMLLr5cvhqCxW1iJyo1ErG0w=";
-  };
-
-  cargoHash = "sha256-0yFKJtwQikP6WRDVWgv7b9e0iUS9AdKpx6VTeNAQ4zs=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  meta = {
-    homepage = "https://git.kittencollective.com/nebkor/joecalsend";
-    description = "Rust terminal client for Localsend";
-    changelog = "https://git.kittencollective.com/nebkor/joecalsend/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [ unfreeRedistributable ];
-    maintainers = with lib.maintainers; [ Cameo007 ];
-    mainProgram = "jocalsend";
-  };
-})
