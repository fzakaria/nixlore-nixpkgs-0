From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] tzdata: anchor checks to the source timestamp
Date: Fri, 24 Jul 2026 02:02:39 +0000
Message-ID: <545092.patch.523174517539@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/523174517539caf85c4dac014ad24110590408bb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the check reference time from the release NEWS timestamp.

Assisted-by: Codex
---
 pkgs/by-name/tz/tzdata/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index ab57261f5d35..c4eabc2b086a 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -97,6 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   checkTarget = "check";
+  preCheck = ''
+    # zonenow.tab can contain distinct zones that merge after the release.
+    # Check its release snapshot rather than the build machine's wall clock.
+    checkFlagsArray+=("CHECK_NOW_TIMESTAMP=$(stat -c %Y NEWS)")
+  '';
 
   installFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "zic=${buildPackages.tzdata.bin}/bin/zic"
