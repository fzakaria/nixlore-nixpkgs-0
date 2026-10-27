From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: `set -e` in `postInstallSaveChecksumPhase`
Date: Tue, 27 Oct 2026 23:05:18 +0000
Message-ID: <579836.patch.96ee5b504d90@nixpkgs.nixlore.dev>
In-Reply-To: <579836@nixpkgs.nixlore.dev>
References: <579836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579836/commits/96ee5b504d90415cef0e2eda077940936bf25f74
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we ignore any error that occurs in the `genchecksum` wrapper.
---
 pkgs/development/compilers/gcc/common/checksum.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
index 34cbbf496dde..bc22fc9c4b89 100644
--- a/pkgs/development/compilers/gcc/common/checksum.nix
+++ b/pkgs/development/compilers/gcc/common/checksum.nix
@@ -35,6 +35,7 @@ in
         mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
         cat > gcc/build/genchecksum <<\EOF
         #!${runtimeShell}
+        set -e
         ${nukeReferences}/bin/nuke-refs $@
         for INPUT in "$@"; do install -Dt "$checksum/inputs/" "$INPUT"; done
         exec build/.genchecksum-wrapped $@
