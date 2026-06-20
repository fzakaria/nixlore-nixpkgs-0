From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripmime: 1.4.0.10 -> 1.4.1.0 https://github.com/inflex/ripMIME/releases/tag/1.4.1.0
Date: Sat, 20 Jun 2026 10:24:57 +0000
Message-ID: <533575.patch.64935ab3ee72@nixpkgs.nixlore.dev>
In-Reply-To: <533575@nixpkgs.nixlore.dev>
References: <533575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533575/commits/64935ab3ee729a09580e947f2d5a761e89a09e59
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripmime/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ri/ripmime/package.nix b/pkgs/by-name/ri/ripmime/package.nix
index ae4f255d5f7d..ab0570aa0dcf 100644
--- a/pkgs/by-name/ri/ripmime/package.nix
+++ b/pkgs/by-name/ri/ripmime/package.nix
@@ -1,15 +1,17 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripmime";
-  version = "1.4.0.10";
-  src = fetchurl {
-    url = "https://pldaniels.com/ripmime/ripmime-${finalAttrs.version}.tar.gz";
-    sha256 = "0sj06ibmlzy34n8v0mnlq2gwidy7n2aqcwgjh0xssz3vi941aqc9";
+  version = "1.4.1.0";
+  src = fetchFromGitHub {
+    owner = "inflex";
+    repo = "ripMIME";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-D05cz10NTkgc+d3BzUvEkrmMGV/iw4r6m6tizc5TmaI=";
   };
 
   preInstall = ''
@@ -32,10 +34,4 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "ripmime";
     license = lib.licenses.bsd3;
   };
-
-  passthru = {
-    updateInfo = {
-      downloadPage = "https://pldaniels.com/ripmime/";
-    };
-  };
 })
