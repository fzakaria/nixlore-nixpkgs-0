From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] soapyremote: use finalAttrs pattern
Date: Sat, 31 Oct 2026 12:31:42 +0000
Message-ID: <581390.patch.430b102e1ca0@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/430b102e1ca0821a232158e5ade979a308a9be6a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index 5137b98af1b5..dfe6cf263db9 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -8,13 +8,9 @@
   avahi,
 }:
 
-let
-  version = "0.5.2-unstable-2024-01-24";
-
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soapyremote";
-  inherit version;
+  version = "0.5.2-unstable-2024-01-24";
 
   src = fetchFromGitHub {
     owner = "pothosware";
@@ -50,4 +46,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "SoapySDRServer";
   };
-}
+})
