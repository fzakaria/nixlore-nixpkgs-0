From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-instafix: remove package
Date: Fri, 19 Jun 2026 03:31:32 +0000
Message-ID: <533171.patch.d5fe71ffc2d7@nixpkgs.nixlore.dev>
In-Reply-To: <533171@nixpkgs.nixlore.dev>
References: <533171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533171/commits/d5fe71ffc2d722f80ef89999780fd8ea34a9011b
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems unmaintained. One alternative is git-absorb and I've heard that
lazygit has a similar feature but haven't tried that yet.
---
 pkgs/by-name/gi/git-instafix/package.nix | 50 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git-instafix/package.nix

diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
deleted file mode 100644
index 410e349fa4fa..000000000000
--- a/pkgs/by-name/gi/git-instafix/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  gitMinimal,
-  lib,
-  libgit2,
-  oniguruma,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  fetchFromGitHub,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "git-instafix";
-  version = "0.2.7";
-
-  src = fetchFromGitHub {
-    owner = "quodlibetor";
-    repo = "git-instafix";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Uz+KQ8cQT3v97EtmbAv2II30dUrFD0hMo/GhnqcdBOs=";
-  };
-
-  cargoHash = "sha256-B0XTk0KxA60AuaS6eO3zF/eA/cTcLwA31ipG4VjvO8Q=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libgit2
-    oniguruma
-  ];
-
-  nativeCheckInputs = [ gitMinimal ];
-
-  env.RUSTONIG_SYSTEM_LIBONIG = true;
-
-  meta = {
-    description = "Quickly fix up an old commit using your currently-staged changes";
-    mainProgram = "git-instafix";
-    homepage = "https://github.com/quodlibetor/git-instafix";
-    changelog = "https://github.com/quodlibetor/git-instafix/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      mightyiam
-      quodlibetor
-    ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6845ce9ff612..75691260b6f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -900,6 +900,7 @@ mapAliases {
   gimp3 = gimp; # Added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
+  git-instafix = throw "git-instafix has been removed, as it is unmaintained upstream"; # Added 2026-06-19
   gitAndTools = throw "gitAndTools has been removed, as the packages are now available at the top level"; # Converted to throw 2025-10-26
   gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-22
   gitversion = throw "'gitversion' has been removed because it produced a broken build and was unmaintained"; # Added 2025-08-30
