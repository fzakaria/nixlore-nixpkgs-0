From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipa: 4.13.1 -> 4.13.7
Date: Wed, 02 Dec 2026 18:23:03 +0000
Message-ID: <596742.patch.673ffcce1258@nixpkgs.nixlore.dev>
In-Reply-To: <596742@nixpkgs.nixlore.dev>
References: <596742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596742/commits/673ffcce1258df9a9963aba49ef79b5b0486acc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update source URL from releases.pagure.org to codeberg.org following the
sunset of pagure.io.

Fixes #596278 (CVE-2026-90958, CVE-2026-109159, CVE-2026-108122,
CVE-2026-107934).

Release notes: https://www.freeipa.org/release-notes/4-13-7.html

(cherry picked from commit 908910fdd27ba75574a0ed9ac2b107d2bde2495c)
---
 pkgs/by-name/fr/freeipa/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freeipa/package.nix b/pkgs/by-name/fr/freeipa/package.nix
index 50a681ef8386..6a2e917a94a2 100644
--- a/pkgs/by-name/fr/freeipa/package.nix
+++ b/pkgs/by-name/fr/freeipa/package.nix
@@ -74,11 +74,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeipa";
-  version = "4.13.1";
+  version = "4.13.7";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/freeipa/freeipa-${finalAttrs.version}.tar.gz";
-    hash = "sha256-U1MSfXxWynK8LUWDdtRX+LDMRRzb0x3Hk5qIBY6RUnw=";
+    url = "https://codeberg.org/freeipa/freeipa/releases/download/release-${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }/freeipa-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dNsiSWzpiTcQ5/VSoHHX0oHpJP2rSaBjlHE8J4jOT9Y=";
   };
 
   nativeBuildInputs = [
