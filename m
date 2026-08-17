From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc(checksum): Use stdenv.shell for checksums
Date: Mon, 17 Aug 2026 05:58:17 +0000
Message-ID: <553534.patch.13b735792c08@nixpkgs.nixlore.dev>
In-Reply-To: <553534@nixpkgs.nixlore.dev>
References: <553534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553534/commits/13b735792c08c36d7a0d9351b9a4b002955ba90c
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postInstallSaveChecksumPhase only runs at build time, so it is safe to
use stdenv.shell here. This avoids building a redundant runtimeShell
during bootstrap.
---
 pkgs/development/compilers/gcc/common/checksum.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
index bc22fc9c4b89..78df58401f12 100644
--- a/pkgs/development/compilers/gcc/common/checksum.nix
+++ b/pkgs/development/compilers/gcc/common/checksum.nix
@@ -4,7 +4,6 @@
   nukeReferences,
   langC,
   langCC,
-  runtimeShell,
   buildIsHost,
   hostIsTarget,
 }:
@@ -34,7 +33,7 @@ in
       postInstallSaveChecksumPhase = ''
         mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
         cat > gcc/build/genchecksum <<\EOF
-        #!${runtimeShell}
+        #!${stdenv.shell}
         set -e
         ${nukeReferences}/bin/nuke-refs $@
         for INPUT in "$@"; do install -Dt "$checksum/inputs/" "$INPUT"; done
