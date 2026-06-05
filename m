From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlefs-fuse: drop
Date: Fri, 05 Jun 2026 14:23:53 +0000
Message-ID: <528445.patch.4f81c7e10145@nixpkgs.nixlore.dev>
In-Reply-To: <528445@nixpkgs.nixlore.dev>
References: <528445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528445/commits/4f81c7e1014555f93570b8a0c863f114e4401662
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlefs-fuse/package.nix | 33 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/li/littlefs-fuse/package.nix

diff --git a/pkgs/by-name/li/littlefs-fuse/package.nix b/pkgs/by-name/li/littlefs-fuse/package.nix
deleted file mode 100644
index 709b80f804af..000000000000
--- a/pkgs/by-name/li/littlefs-fuse/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fuse,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "littlefs-fuse";
-  version = "2.7.15";
-  src = fetchFromGitHub {
-    owner = "littlefs-project";
-    repo = "littlefs-fuse";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-01jVoKxctHy53A/dCTNeteoQD21f6TYkEFLob2wfGoM=";
-  };
-  buildInputs = [ fuse ];
-  installPhase = ''
-    runHook preInstall
-    install -D lfs $out/bin/littlefs-fuse
-    ln -s $out/bin/littlefs-fuse $out/bin/mount.littlefs
-    ln -s $out/bin $out/sbin
-    runHook postInstall
-  '';
-  meta = finalAttrs.src.meta // {
-    description = "FUSE wrapper that puts the littlefs in user-space";
-    license = lib.licenses.bsd3;
-    mainProgram = "littlefs-fuse";
-    inherit (fuse.meta) platforms;
-    # fatal error: 'linux/fs.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..ad9c776135b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1315,6 +1315,7 @@ mapAliases {
   linuxstopmotion = throw "'linuxstopmotion' has been renamed to/replaced by 'stopmotion'"; # Converted to throw 2025-10-27
   liquidfun = throw "liquidfun has been removed, as it has failed to build (and so presumed unused) for 10 years"; # Added 2025-12-19
   Literate = throw "'Literate' has been renamed to/replaced by 'literate'"; # Converted to throw 2025-10-27
+  littlefs-fuse = throw "'littlefs-fuse' has been removed as it depends on fues2, which has has been deprecated"; # Added 2026-05-05
   littlenavmap = throw "littlenavmap has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   live-chart = throw "live-chart has been removed as it is no longer used in Nixpkgs. livechart-2 (elementary's fork) is available as pantheon.live-chart"; # Added 2025-10-10
   lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
