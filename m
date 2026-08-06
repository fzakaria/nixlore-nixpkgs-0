From: "yottanami" <yottanami@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: fix install-check phase
Date: Thu, 06 Aug 2026 15:10:53 +0000
Message-ID: <549905.patch.50b6da598c17@nixpkgs.nixlore.dev>
In-Reply-To: <549905@nixpkgs.nixlore.dev>
References: <549905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549905/commits/50b6da598c177b707293a93ca40f7b9d5a12dcb3
X-GitHub-Login: yottanami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv's setup.sh only ever reads the singular checkTarget (for the
regular check phase) and installCheckTarget (for the install-check
phase, gated by doInstallCheck). The plural checkTargets set here is
never read by anything, so it silently did nothing and the intended
installcheck target never ran.

Replace it with doInstallCheck and installCheckTarget so the
install-check phase actually runs against the installed tree.

Assisted-by: Claude (Anthropic, claude-sonnet-5)
---
 pkgs/by-name/fi/findent/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index 08e5327aa3eb..189d0dc3ca9b 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -16,8 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doCheck = true;
+  doInstallCheck = true;
 
-  checkTargets = [ "installcheck" ];
+  installCheckTarget = "installcheck";
 
   meta = {
     description = "Fortran source code formatter";
