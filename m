From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] fossil: move install flags to the dedicated attr, manual and completion - to `postInstall`
Date: Sat, 23 May 2026 23:01:54 +0000
Message-ID: <523480.patch.cac360f6c632@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/cac360f6c632f3fa8be109fd8042529aa44ea2ea
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also that `mkdir` was redundant, `make install` already does it
---
 pkgs/applications/version-management/fossil/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
index d39d347770e0..ed1a637a0e22 100644
--- a/pkgs/applications/version-management/fossil/default.nix
+++ b/pkgs/applications/version-management/fossil/default.nix
@@ -55,10 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     export USER=nonexistent-but-specified-user
   '';
 
-  installPhase = ''
-    mkdir -p $out/bin
-    INSTALLDIR=$out/bin make install
+  installFlags = [ "INSTALLDIR=$(out)/bin" ];
 
+  postInstall = ''
     installManPage fossil.1
     installShellCompletion --name fossil.bash tools/fossil-autocomplete.bash
   '';
