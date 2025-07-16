From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] pruneLibtoolFiles: drop
Date: Wed, 16 Jul 2025 20:24:54 +0000
Message-ID: <425903.patch.01b8d40f1974@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/01b8d40f1974d6a9683322112128b1404dc36cf1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added to the stdenv in 44c9c27d545c171356860580307696f47b2076fc.
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 4 ----
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2f981db3a5f9..c95c02f0a5f6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1583,6 +1583,7 @@ mapAliases {
   powerdns = pdns; # Added 2022-03-28
   presage = throw "presage has been removed, as it has been unmaintained since 2018"; # Added 2024-03-24
   projectm = throw "Since version 4, 'projectm' has been split into 'libprojectm' (the library) and 'projectm-sdl-cpp' (the SDL2 frontend). ProjectM 3 has been moved to 'projectm_3'"; # Added 2024-11-10
+  pruneLibtoolFiles = throw "pruneLibtoolFiles has been removed as it is part of the stdenv"; # Added 2025-07-16
 
   cstore_fdw = postgresqlPackages.cstore_fdw;
   pg_cron = postgresqlPackages.pg_cron;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7056c5175f95..d0a270b79ee2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -729,10 +729,6 @@ with pkgs;
     patchRcPathPosix
     ;
 
-  pruneLibtoolFiles = makeSetupHook {
-    name = "prune-libtool-files";
-  } ../build-support/setup-hooks/prune-libtool-files.sh;
-
   closureInfo = callPackage ../build-support/closure-info.nix { };
 
   serverspec = callPackage ../tools/misc/serverspec { };
