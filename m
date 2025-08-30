From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib.licenses: replace gpl2UBDLPlus license with ubdlException
Date: Sat, 30 Aug 2025 13:10:54 +0000
Message-ID: <438617.patch.6eb1dcaac0da@nixpkgs.nixlore.dev>
In-Reply-To: <438617@nixpkgs.nixlore.dev>
References: <438617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438617/commits/6eb1dcaac0da9a9fc76305a34e27871738e24491
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                 | 10 +++++-----
 pkgs/by-name/ip/ipxe/package.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 72eb6d228bd0..deb8dadfedfc 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -650,11 +650,6 @@ lib.mapAttrs mkLicense (
       fullName = "GNU General Public License v2.0 only";
     };
 
-    gpl2UBDLPlus = {
-      fullName = "GNU General Public License v3.0 or later (with UBDL exception)";
-      url = "https://spdx.org/licenses/UBDL-exception.html";
-    };
-
     gpl2Oss = {
       fullName = "GNU General Public License version 2 only (with OSI approved licenses linking exception)";
       url = "https://www.mysql.com/about/legal/licensing/foss-exception";
@@ -1326,6 +1321,11 @@ lib.mapAttrs mkLicense (
       url = "https://github.com/PixarAnimationStudios/OpenUSD/blob/release/LICENSE.txt";
     };
 
+    ubdlException = {
+      spdxId = "UBDL-exception";
+      fullName = "Unmodified Binary Distribution exception";
+    };
+
     ucd = {
       fullName = "Unicode Character Database License";
       url = "https://fedoraproject.org/wiki/Licensing:UCD";
diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index f8e3876f45e1..43aeb7b4077f 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd2
       bsd3
       gpl2Only
-      gpl2UBDLPlus
+      ubdlException
       isc
       mit
       mpl11
