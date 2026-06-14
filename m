From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] {nss,nss_latest}: Determine AltiVec & VSX support via <platform>.*Support settings
Date: Sun, 14 Jun 2026 23:39:15 +0000
Message-ID: <531816.patch.2fe6aaaca270@nixpkgs.nixlore.dev>
In-Reply-To: <531816@nixpkgs.nixlore.dev>
References: <531816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531816/commits/2fe6aaaca270e77dd0e666a6285ae3f550fd88a2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index f2a2c831962c..840affd14a0b 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation rec {
       target = getArch stdenv.hostPlatform;
       target_system = stdenv.hostPlatform.uname.system;
       host = getArch stdenv.buildPlatform;
-      targetIsPpc64le = stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian;
 
       buildFlags = [
         "-v"
@@ -129,8 +128,8 @@ stdenv.mkDerivation rec {
         "-DOS=${target_system}"
       ]
       ++ lib.optionals stdenv.hostPlatform.isPower [
-        "-Ddisable_altivec=${if targetIsPpc64le then "0" else "1"}"
-        "-Ddisable_crypto_vsx=${if targetIsPpc64le then "0" else "1"}"
+        "-Ddisable_altivec=${if stdenv.hostPlatform.altivecSupport then "0" else "1"}"
+        "-Ddisable_crypto_vsx=${if stdenv.hostPlatform.vsx-2Support then "0" else "1"}"
       ]
       ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
         "--disable-tests"
