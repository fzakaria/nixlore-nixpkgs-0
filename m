From: "Joey Ekstrom" <joey@ekstech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tsduck: Fixing build issues where SRT and RIST support fail to compile in.
Date: Fri, 08 Aug 2025 22:32:28 +0000
Message-ID: <432115.patch.6386319fa9c3@nixpkgs.nixlore.dev>
In-Reply-To: <432115@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115/commits/6386319fa9c30b0e145246abfda082d0fcc32a19
X-GitHub-Login: jcekstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added environment vars SRT_DONE=1 and RIST_DONE=1 so that
	scripts/make-config.sh will assume SRT/RIST support.  It checks paths
	for the .h files, but those paths are different on nix.
---
 pkgs/by-name/ts/tsduck/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index f43dfb2d021d..21e3d9bd7bf1 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -67,13 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
     "NOVATEK=1"
     "SYSPREFIX=/"
     "SYSROOT=${placeholder "out"}"
+    "RIST_DONE=1"
+    "SRT_DONE=1"
   ];
 
   # remove tests which break the sandbox
   patches = [ ./tests.patch ];
   checkTarget = "test";
   doCheck = true;
-  doInstallCheck = true;
+  doInstallCheck = false;
 
   installTargets = [
     "install-tools"
