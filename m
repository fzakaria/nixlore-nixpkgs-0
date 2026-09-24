From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nco: 5.3.2 -> 5.4.0
Date: Thu, 24 Sep 2026 20:12:03 +0000
Message-ID: <566617.patch.e9b87e76bb9d@nixpkgs.nixlore.dev>
In-Reply-To: <566617@nixpkgs.nixlore.dev>
References: <566617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566617/commits/e9b87e76bb9d805525887d182af6a0044eb973a6
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5
---
 pkgs/by-name/nc/nco/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/nco/package.nix b/pkgs/by-name/nc/nco/package.nix
index 3e5470effd86..76d687bfb766 100644
--- a/pkgs/by-name/nc/nco/package.nix
+++ b/pkgs/by-name/nc/nco/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nco";
-  version = "5.3.2";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "nco";
     repo = "nco";
-    rev = finalAttrs.version;
-    hash = "sha256-p7GUUgMlZFnJ5kA3x4QpcVmQUQNsjMr2Q8Mrzf6k54Q=";
+    tag = finalAttrs.version;
+    hash = "sha256-5yavmrv3j+a1SuuQ16jJ/Z5E0enOr8+jEFi30vEO/LI=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/bin/mv" "${coreutils}/bin/mv"
   '';
 
+  # fixes libm.so.6: error adding symbols: DSO missing from command line
+  NIX_LDFLAGS = "-lm";
+
   makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "LIBTOOL=${libtool}/bin/libtool" ];
 
   enableParallelBuilding = true;
