From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] soapyhackrf: use finalAttrs pattern
Date: Sat, 31 Oct 2026 12:31:33 +0000
Message-ID: <581390.patch.b749d046aa42@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/b749d046aa424920af1f93efe92a51a442f5481e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyhackrf/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/so/soapyhackrf/package.nix b/pkgs/by-name/so/soapyhackrf/package.nix
index c54f9c27fe04..d0681cd529ee 100644
--- a/pkgs/by-name/so/soapyhackrf/package.nix
+++ b/pkgs/by-name/so/soapyhackrf/package.nix
@@ -9,18 +9,14 @@
   soapysdr,
 }:
 
-let
-  version = "0.3.4";
-
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soapyhackrf";
-  inherit version;
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyHackRF";
-    rev = "soapy-hackrf-${version}";
+    rev = "soapy-hackrf-${finalAttrs.version}";
     sha256 = "sha256-fzPYHJAPX8FkFxPXpLlUagTd/NoamRX0YnxHwkbV1nI=";
   };
 
@@ -49,4 +45,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ markuskowa ];
     platforms = lib.platforms.unix;
   };
-}
+})
