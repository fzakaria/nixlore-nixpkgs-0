From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc: fix install argument order in `postInstallSaveChecksumPhase`
Date: Fri, 30 Oct 2026 13:46:15 +0000
Message-ID: <580989.patch.d7d04e7ed026@nixpkgs.nixlore.dev>
In-Reply-To: <580989@nixpkgs.nixlore.dev>
References: <580989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580989/commits/d7d04e7ed026f36e5797d11f8ef388556cc835c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-t` requires the target directory to be passed first. Apparently this
never worked correctly.

(cherry picked from commit d61fe84f3915fc02ab167b7f7d0a977c6a14fa93)
---
 pkgs/development/compilers/gcc/common/checksum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
index 45c5e4340305..34cbbf496dde 100644
--- a/pkgs/development/compilers/gcc/common/checksum.nix
+++ b/pkgs/development/compilers/gcc/common/checksum.nix
@@ -36,7 +36,7 @@ in
         cat > gcc/build/genchecksum <<\EOF
         #!${runtimeShell}
         ${nukeReferences}/bin/nuke-refs $@
-        for INPUT in "$@"; do install -Dt $INPUT $checksum/inputs/; done
+        for INPUT in "$@"; do install -Dt "$checksum/inputs/" "$INPUT"; done
         exec build/.genchecksum-wrapped $@
         EOF
         chmod +x gcc/build/genchecksum
