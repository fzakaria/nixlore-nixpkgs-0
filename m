From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neard: 0.19-unstable-2024-07-02 -> 0.20
Date: Tue, 30 Jun 2026 12:54:30 +0000
Message-ID: <537050.patch.3e65f2524e55@nixpkgs.nixlore.dev>
In-Reply-To: <537050@nixpkgs.nixlore.dev>
References: <537050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537050/commits/3e65f2524e55feaa90b684ff6707fc0bdc979854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/linux-nfc/neard/blob/v0.20/ChangeLog
(cherry picked from commit 978ebe0ff8f85312f9f02c37a14e3143a8070cb7)
---
 pkgs/by-name/ne/neard/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/neard/package.nix b/pkgs/by-name/ne/neard/package.nix
index 963168dfd6fc..01b7e8a29e49 100644
--- a/pkgs/by-name/ne/neard/package.nix
+++ b/pkgs/by-name/ne/neard/package.nix
@@ -13,9 +13,9 @@
   python3Packages,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "neard";
-  version = "0.19-unstable-2024-07-02";
+  version = "0.20";
 
   outputs = [
     "out"
@@ -25,8 +25,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "linux-nfc";
     repo = "neard";
-    rev = "a0a7d4d677800a39346f0c89d93d0fe43a95efad";
-    hash = "sha256-6BgX7cJwxX+1RX3wU+HY/PIBgzomzOKemnl0SDLJNro=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ty2jXaSuaI+ZuRBSpdh36Yi3V5nd8jGI43Jc9cLkMW4=";
   };
 
   postPatch = ''
@@ -50,7 +50,6 @@ stdenv.mkDerivation {
     "--enable-tools"
     "--with-sysconfdir=/etc"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-    "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
   ];
 
   buildInputs = [
@@ -76,10 +75,11 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    changelog = "https://github.com/linux-nfc/neard/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Near Field Communication manager";
     homepage = "https://01.org/linux-nfc";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
