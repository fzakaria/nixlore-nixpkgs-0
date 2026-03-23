From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5Packages.ldutils: move env variables into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:32:03 +0000
Message-ID: <502544.patch.dc3d76a9463a@nixpkgs.nixlore.dev>
In-Reply-To: <502544@nixpkgs.nixlore.dev>
References: <502544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502544/commits/dc3d76a9463a969b2c256434a31bb1d34b0d5864
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldutils/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ldutils/default.nix b/pkgs/development/libraries/ldutils/default.nix
index c34e77f19294..3a19c4902ecd 100644
--- a/pkgs/development/libraries/ldutils/default.nix
+++ b/pkgs/development/libraries/ldutils/default.nix
@@ -28,8 +28,10 @@ mkDerivation {
 
   qmakeFlags = [ "ldutils.pro" ];
 
-  LDUTILS_LIB = placeholder "out";
-  LDUTILS_INCLUDE = placeholder "out";
+  env = {
+    LDUTILS_LIB = placeholder "out";
+    LDUTILS_INCLUDE = placeholder "out";
+  };
 
   meta = {
     description = "Headers and link library for other ldutils projects";
