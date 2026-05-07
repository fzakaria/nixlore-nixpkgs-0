From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythia: modernize derivation
Date: Thu, 07 May 2026 22:13:54 +0000
Message-ID: <517825.patch.3a73a0c0aba6@nixpkgs.nixlore.dev>
In-Reply-To: <517825@nixpkgs.nixlore.dev>
References: <517825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517825/commits/3a73a0c0aba6bdb4bcd44029c537c5ea8557980b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pythia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
index ac045173449f..cbb0fa60c5dc 100644
--- a/pkgs/by-name/py/pythia/package.nix
+++ b/pkgs/by-name/py/pythia/package.nix
@@ -15,15 +15,15 @@ let
   hepmc = hepmc2;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pythia";
   version = "8.317";
 
   src = fetchurl {
     url = "https://pythia.org/download/pythia83/pythia${
-      builtins.replaceStrings [ "." ] [ "" ] version
+      builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }.tgz";
-    sha256 = "sha256-GuVR0U2sSV3f5rNEeSA16+QQ/mxgBNRKM14Ozg50Wt8=";
+    hash = "sha256-GuVR0U2sSV3f5rNEeSA16+QQ/mxgBNRKM14Ozg50Wt8=";
   };
 
   nativeBuildInputs = [ rsync ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
@@ -60,4 +60,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
