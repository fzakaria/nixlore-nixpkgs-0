From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.rtl88x2bu: update version number and use unstableGitUpdater
Date: Mon, 09 Nov 2026 09:06:44 +0000
Message-ID: <585321.patch.2ddfd3f53af4@nixpkgs.nixlore.dev>
In-Reply-To: <585321@nixpkgs.nixlore.dev>
References: <585321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585321/commits/2ddfd3f53af4d63140c6cb2e4694ee70efab628f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable version numbers should start with 0 when it has no suitable
preceding releases.
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index ac67c694a499..97b3e12bb149 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -5,12 +5,12 @@
   kernel,
   kernelModuleMakeFlags,
   bc,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2026-10-27";
+  version = "0-unstable-2026-10-27";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -40,7 +40,9 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
 
   meta = {
     description = "Realtek rtl88x2bu driver";
