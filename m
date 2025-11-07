From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.system-linux-proc: move it to configuration-hackage2nix/main.yaml
Date: Fri, 07 Nov 2025 14:06:45 +0000
Message-ID: <459465.patch.3316cb74c71f@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465/commits/3316cb74c71f196ff567b5b538ad4c18607ead21
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix       | 2 --
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 8598b9dd12e6..d070325155d1 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -355,8 +355,6 @@ self: super:
     gtk-traymanager = markBroken super.gtk-traymanager;
     pipes-zlib = markBroken super.pipes-zlib;
     pthread = markBroken super.pthread;
-    # 2025-11-07: Broken since 2018 - https://github.com/NixOS/nixpkgs/pull/459465
-    system-linux-proc = markBroken super.system-linux-proc;
     # 2025-11-07: Broken since 2021 - https://github.com/NixOS/nixpkgs/pull/459465
     gerrit = markBroken super.gerrit;
     # 2025-11-07: Broken since 2023 - https://github.com/NixOS/nixpkgs/pull/459465
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 8fa57f8401d9..13ccab88fbfa 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -765,6 +765,7 @@ unsupported-platforms:
   sockets:                                      [ platforms.darwin ] # depends on posix-api
   spade:                                        [ platforms.darwin ] # depends on sdl2-mixer, which doesn't work on darwin
   synthesizer-alsa:                             [ platforms.darwin ]
+  system-linux-proc:                            [ platforms.darwin ]
   taffybar:                                     [ platforms.darwin ]
   termonad:                                     [ platforms.darwin ]
   tokyotyrant-haskell:                          [ platforms.darwin ]
