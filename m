From: "seike" <seike@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rpki-client: update code based on review
Date: Sun, 28 Sep 2025 14:15:26 +0000
Message-ID: <446920.patch.39dfb62cd196@nixpkgs.nixlore.dev>
In-Reply-To: <446920@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920/commits/39dfb62cd196e8f2ba7aaf83173ed95da7819b9f
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpki-client/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
index a230a80c4354..7cdde51ae8a8 100644
--- a/pkgs/by-name/rp/rpki-client/package.nix
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -19,19 +19,19 @@ let
     name = "portable";
     owner = "rpki-client";
     repo = "rpki-client-openbsd";
-    rev = "master";
+    tag = "rpki-client-9.6";
     sha256 = "sha256-mdg2gbwG+sm+a3HtLhzVy1pHtuTf8RmkrQFq5yKfrKA=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rpki-client";
   version = "9.6";
 
   src = fetchFromGitHub {
     owner = "rpki-client";
     repo = "rpki-client-portable";
-    rev = version;
-    sha256 = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";
   };
 
   nativeBuildInputs = [
@@ -54,11 +54,11 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
-  meta = with lib; {
+  meta = {
     description = "rpki-client is a FREE, easy-to-use implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";
-    license = licenses.isc;
+    license = lib.licenses.isc;
     homepage = "https://rpki-client.org";
-    maintainers = with maintainers; [ seike ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ seike ];
+    platforms = lib.platforms.linux;
   };
-}
+})
