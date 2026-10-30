From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: `set -e` in `postInstallSaveChecksumPhase`
Date: Fri, 30 Oct 2026 13:46:16 +0000
Message-ID: <580989.patch.dbbe1125deb6@nixpkgs.nixlore.dev>
In-Reply-To: <580989@nixpkgs.nixlore.dev>
References: <580989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580989/commits/dbbe1125deb6727344d7f57ec42e0064e4a7e047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we ignore any error that occurs in the `genchecksum` wrapper.

(cherry picked from commit 96ee5b504d90415cef0e2eda077940936bf25f74)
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
