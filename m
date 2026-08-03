From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-askpass-fullscreen: drop
Date: Mon, 03 Aug 2026 16:04:10 +0000
Message-ID: <548859.patch.7ab5a3bc6bd2@nixpkgs.nixlore.dev>
In-Reply-To: <548859@nixpkgs.nixlore.dev>
References: <548859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548859/commits/7ab5a3bc6bd2d3dcd0193ded0a2411dd1f409553
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh-askpass-fullscreen provides an askpass GUI using GTK 2, and does not
support any newer versions. It has received very few changes in many
years (https://github.com/atj/ssh-askpass-fullscreen/blob/master/ChangeLog),
and in an issue about migrating to GTK 3 or 4 upstream, the author said
that they did not use the application any longer and there has been no
activity on the issue since 2022. Thus, it seems unlikely that it will
migrate away in the forseeable future.
---
 .../ss/ssh-askpass-fullscreen/package.nix     | 43 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ss/ssh-askpass-fullscreen/package.nix

diff --git a/pkgs/by-name/ss/ssh-askpass-fullscreen/package.nix b/pkgs/by-name/ss/ssh-askpass-fullscreen/package.nix
deleted file mode 100644
index a1d89ccdda51..000000000000
--- a/pkgs/by-name/ss/ssh-askpass-fullscreen/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  gtk2,
-  openssh,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ssh-askpass-fullscreen";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "atj";
-    repo = "ssh-askpass-fullscreen";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-1GER+SxTpbMiYLwFCwLX/hLvzCIqutyvQc9DNJ7d1C0=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk2
-    openssh
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://github.com/atj/ssh-askpass-fullscreen";
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Small, fullscreen SSH askpass GUI using GTK+2";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "ssh-askpass-fullscreen";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..41ca7474bf3d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2244,6 +2244,7 @@ mapAliases {
   sqlbag = throw "sqlbag has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   squirreldisk = throw "'squirreldisk' has been removed as it depended on webkitgtk 4.0"; # Added 2026-06-07
   src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
+  ssh-ashkpass-fullscreen = throw "'ssh-askpass-fullscreen' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
   stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
   stalwart = warnAlias "`stalwart` is currently pinned to `0.15.5`. If `0.16.x` is needed, it is available as `stalwart_0_16`. Note: `stalwart_0_16` is not compatible with `services.stalwart` at this time." stalwart_0_15;
