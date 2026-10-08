From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openloco: 26.04 -> 26.09
Date: Thu, 08 Oct 2026 00:35:26 +0000
Message-ID: <571556.patch.19a11c488540@nixpkgs.nixlore.dev>
In-Reply-To: <571556@nixpkgs.nixlore.dev>
References: <571556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571556/commits/19a11c4885402109dc58cab3b43ce07b4b5e011b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openloco/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 88776fb9ece5..ca60c40bbd18 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -22,20 +22,20 @@ let
   };
 
   openloco-objects = fetchurl {
-    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.8/objects.zip";
-    sha256 = "sha256-ZYiR2UpGBAt79x39fwG7wd2mRwcSyz3AdIKTH+tQE8c=";
+    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.12/objects.zip";
+    sha256 = "sha256-nmWWqqUrIpbPx3m746qwHQ+zfvYfyyPNDl/00rnoRso=";
   };
 
 in
 stdenv.mkDerivation rec {
   pname = "openloco";
-  version = "26.04";
+  version = "26.09";
 
   src = fetchFromGitHub {
     owner = "OpenLoco";
     repo = "OpenLoco";
     tag = "v${version}";
-    hash = "sha256-tOvqDJfF6iG05EatUdWGp4wv8UDXdDs1frQ9FMF5myU=";
+    hash = "sha256-qAppsd/aznLs2HMfbGg+mKx6RwFeJCrYL7qxXc+UdWc=";
   };
 
   postPatch = ''
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     sed -i '/#define OPENLOCO_NAME "OpenLoco"/a\
     #define OPENLOCO_VERSION_TAG "${version}"\
     #define OPENLOCO_BRANCH "master"\
-    #define OPENLOCO_COMMIT_SHA1_SHORT "b79ace0"'\
+    #define OPENLOCO_COMMIT_SHA1_SHORT "ec72a7d"'\
       src/Version/include/OpenLoco/Version.hpp
 
     # prefetch sfl header sources
