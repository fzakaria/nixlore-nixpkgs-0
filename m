From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysilero-vad: unbreak on darwin
Date: Wed, 26 Aug 2026 22:53:26 +0000
Message-ID: <556850.patch.3ce269e395ec@nixpkgs.nixlore.dev>
In-Reply-To: <556850@nixpkgs.nixlore.dev>
References: <556850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556850/commits/3ce269e395eca522f796c1320e74a5fc9a745d76
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage was fixed in v3.3.1.

Fixes: #491459
---
 pkgs/development/python-modules/pysilero-vad/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index 0966ced4a911..fbe04b2dadff 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage (finalAttrs: {
   '';
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin; # ld: unknown option: --disable-new-dtags
     description = "Pre-packaged voice activity detector using silero-vad";
     homepage = "https://github.com/rhasspy/pysilero-vad";
     changelog = "https://github.com/rhasspy/pysilero-vad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
