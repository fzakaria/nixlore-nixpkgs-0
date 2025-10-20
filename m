From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Mon, 20 Oct 2025 20:15:54 +0000
Message-ID: <453987.patch.01d7fe1107be@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987/commits/01d7fe1107be9cfb14ab2b409d5609b18074a2b5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgmt/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
index 53eff1083ada..b96bdeef89f2 100644
--- a/pkgs/by-name/mg/mgmt/package.nix
+++ b/pkgs/by-name/mg/mgmt/package.nix
@@ -12,28 +12,15 @@
 }:
 buildGoModule rec {
   pname = "mgmt";
-  version = "unstable-2022-10-24";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "purpleidea";
     repo = "mgmt";
-    rev = "d8820fa1855668d9e0f7a7829d9dd0d122b2c5a9";
-    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
+    tag = version;
+    hash = "sha256-Qi9KkWzFOqmUp5CSHxzQabQ8bVnBbxxKS/W6aLBTv6k=";
   };
 
-  # patching must be done in prebuild, so it is shared with goModules
-  # see https://github.com/NixOS/nixpkgs/issues/208036
-  preBuild = ''
-    for file in `find -name Makefile -type f`; do
-      substituteInPlace $file --replace "/usr/bin/env " ""
-    done
-
-    substituteInPlace lang/types/Makefile \
-      --replace "unset GOCACHE && " ""
-    patchShebangs misc/header.sh
-    make lang funcgen
-  '';
-
   buildInputs = [
     augeas
     libvirt
@@ -56,7 +43,7 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-Dtqy4TILN+7JXiHKHDdjzRTsT8jZYG5sPudxhd8znXY=";
+  vendorHash = "sha256-XZTDqN5nQqze41Y/jOhT3mFHXeR2oPjXpz7CJuPOi8k=";
 
   meta = with lib; {
     description = "Next generation distributed, event-driven, parallel config management";
