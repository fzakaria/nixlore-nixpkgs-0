From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: make static archive fixup deterministic
Date: Fri, 22 May 2026 10:01:55 +0000
Message-ID: <522975.patch.340954787641@nixpkgs.nixlore.dev>
In-Reply-To: <522975@nixpkgs.nixlore.dev>
References: <522975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522975/commits/340954787641b5a2c2cfb44e7452b27234def93f
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use ar -s instead of ranlib when restoring static archive indexes after stripping on Darwin, avoiding sandbox uid/gid metadata in archive symbol tables.

Assisted-by: OpenCode (openai/gpt-5.5)
---
 pkgs/build-support/bintools-wrapper/default.nix | 1 +
 pkgs/build-support/setup-hooks/strip.sh         | 5 +++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index b97eb905bd31..402f7bea47dc 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -408,6 +408,7 @@ stdenvNoCC.mkDerivation {
     ###
     + optionalString (targetPlatform.isDarwin && !(bintools.isGNU or false)) ''
       echo "export ZERO_AR_DATE=1" >> $out/nix-support/setup-hook
+      echo "export NIX_STRIP_STATIC_ARCHIVE_RANLIB_CMD='ar -s'" >> $out/nix-support/setup-hook
     ''
 
     + ''
diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index f340ac49acd4..68a3118bde21 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -96,7 +96,8 @@ stripDirs() {
         # This usually causes linking failures against static libs like:
         #   ld: ...-i686-w64-mingw32-stage-final-gcc-13.0.0-lib/i686-w64-mingw32/lib/libstdc++.dll.a:
         #     error adding symbols: archive has no index; run ranlib to add one
-        # Restore the index by running 'ranlib'.
-        find $paths -name '*.a' -type f -exec $ranlibCmd '{}' \; 2>/dev/null
+        # Restore the index by running 'ranlib', or a platform-specific equivalent.
+        local archiveRanlibCmd="${NIX_STRIP_STATIC_ARCHIVE_RANLIB_CMD:-$ranlibCmd}"
+        find $paths -name '*.a' -type f -exec $archiveRanlibCmd '{}' \; 2>/dev/null
     fi
 }
