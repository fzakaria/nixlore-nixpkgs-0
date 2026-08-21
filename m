From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.licenses: drop sudo in favor of isc
Date: Fri, 21 Aug 2026 11:33:10 +0000
Message-ID: <555029.patch.96e29804b9c3@nixpkgs.nixlore.dev>
In-Reply-To: <555029@nixpkgs.nixlore.dev>
References: <555029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555029/commits/96e29804b9c3c45481b902ca0fc8da8ab91eb755
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license text matches `ISC` and spdx is seems to be in agreement with this https://github.com/spdx/license-list-XML/issues/3010
---
 lib/licenses/licenses.nix        | 6 ------
 pkgs/by-name/su/sudo/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index ae55f5f106fd..e998340efdb0 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1481,12 +1481,6 @@ lib.mapAttrs mkLicense (
       fullName = "MIT-STK License";
     };
 
-    sudo = {
-      shortName = "sudo";
-      fullName = "Sudo License (ISC-style)";
-      url = "https://www.sudo.ws/about/license/";
-    };
-
     sustainableUse = {
       spdxId = "SUL-1.0";
       fullName = "Sustainable Use License";
diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
index 0bf75a502dbb..4bcce4ad2d05 100644
--- a/pkgs/by-name/su/sudo/package.nix
+++ b/pkgs/by-name/su/sudo/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     license =
       with lib.licenses;
       AND [
-        sudo
+        isc
         bsdAskToEndorse
         bsd2
         bsd3
