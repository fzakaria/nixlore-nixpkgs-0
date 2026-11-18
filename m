From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuatara: drop
Date: Wed, 18 Nov 2026 14:20:16 +0000
Message-ID: <589933.patch.59d3409d1e52@nixpkgs.nixlore.dev>
In-Reply-To: <589933@nixpkgs.nixlore.dev>
References: <589933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589933/commits/59d3409d1e52c5c27cf32e0eabb9a5146d198b65
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuatara requires zig 0.13, which is being removed in preparation for
removing llvm 18. its last upstream commit was april 2025, and there
seem to be no signs of it migrating to newer zig versions. thus, it
seems appropriate to remove it.
---
 pkgs/by-name/tu/tuatara/package.nix | 51 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/tu/tuatara/package.nix

diff --git a/pkgs/by-name/tu/tuatara/package.nix b/pkgs/by-name/tu/tuatara/package.nix
deleted file mode 100644
index b473431a23a5..000000000000
--- a/pkgs/by-name/tu/tuatara/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  zig_0_13,
-  nix-update-script,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "tuatara";
-  version = "1631040452-unstable-2025-04-29";
-
-  src = fetchFromGitHub {
-    owner = "q60";
-    repo = "tuatara";
-    rev = "bc093e5fe1cb8dec667806f1b41c8e4e913368e8";
-    hash = "sha256-GLOb2vqDlcCQ3bPXC50t1j+DJFhl8JK117t7uRLrBbk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ zig_0_13 ];
-
-  preBuild = ''
-    export ZIG_LOCAL_CACHE_DIR=$TMPDIR/zig-cache
-    export ZIG_GLOBAL_CACHE_DIR=$TMPDIR/zig-global-cache
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Ziggidy *nix system info fetcher";
-    longDescription = ''
-      tuatara is a ziggidy *nix system info fetcher. WIP. It is
-      descendant of disfetch. Although sharing some common concepts
-      and principles, they are different.
-
-      The main difference of tuatara from disfetch is that tuatara
-      will be highly customizable, while disfetch won't, because it
-      covers minimalism and simplicity. Though, they will share some
-      other principles regarding showing only needed information,
-      being fast and reliable and sharing the same handmade logos with
-      the principle of not-more-or-less-than 8 rows.
-    '';
-    homepage = "https://github.com/q60/tuatara";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ yiyu ];
-    mainProgram = "tuatara";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fe3b88917949..78513f76a073 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2804,6 +2804,7 @@ mapAliases {
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
   ttf_bitstream_vera = throw "'ttf_bitstream_vera' has been renamed to 'ttf-bitstream-vera'"; # Added 2026-09-29
+  tuatara = throw "'tuatara' has been removed because it relied on Zig 0.13"; # Added 2026-11-18
   turses = throw "'turses' has been removed because it was archived upstream on 2025-01-11"; # Added 2026-10-08
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
