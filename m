From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readstat: fix build failure
Date: Wed, 16 Jul 2025 19:09:48 +0000
Message-ID: <425879.patch.dd958651e829@nixpkgs.nixlore.dev>
In-Reply-To: <425879@nixpkgs.nixlore.dev>
References: <425879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425879/commits/dd958651e8290aa2b4f2174fbe2b8ee37225942d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gettext 0.25 has been breaking older autoconf setups. Patch it out.
---
 pkgs/by-name/re/readstat/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readstat/package.nix b/pkgs/by-name/re/readstat/package.nix
index 627788996e82..ba0e9097d245 100644
--- a/pkgs/by-name/re/readstat/package.nix
+++ b/pkgs/by-name/re/readstat/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   autoreconfHook,
   pkg-config,
-  libiconv,
+  libtool,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +20,14 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Remove `gettext` requirement
+    # https://github.com/WizardMac/ReadStat/issues/341
+    (fetchpatch {
+      url = "https://github.com/WizardMac/ReadStat/pull/342/commits/b5512b32d3b3c39e2f0c322df1339a3c61f73712.patch";
+      hash = "sha256-k1yeplrx3pFPl5qzLfsAaj+qunv1BqOZypA05xSolaQ=";
+    })
+
+    # Add (void) to remove -Wstrict-prototypes warnings
     (fetchpatch {
       url = "https://github.com/WizardMac/ReadStat/commit/211c342a1cfe46fb7fb984730dd7a29ff4752f35.patch";
       hash = "sha256-nkaEgusylVu7NtzSzBklBuOnqO9qJPovf0qn9tTE6ls=";
@@ -36,10 +44,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libtool
   ];
 
-  buildInputs = [ libiconv ];
-
   enableParallelBuilding = true;
 
   meta = {
