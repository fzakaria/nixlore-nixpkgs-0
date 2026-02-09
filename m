From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/51] fedimint: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:32 +0000
Message-ID: <488870.patch.f1f40778d1ef@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/f1f40778d1efb6149e0bbcc695964c99e0ad4d73
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fedimint/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
index a6a436c094b9..86dfd656f004 100644
--- a/pkgs/by-name/fe/fedimint/package.nix
+++ b/pkgs/by-name/fe/fedimint/package.nix
@@ -65,11 +65,13 @@ rustPlatform.buildRustPackage rec {
     cp -a $releaseDir/devimint $devimint/bin/
   '';
 
-  PROTOC = "${buildPackages.protobuf}/bin/protoc";
-  PROTOC_INCLUDE = "${protobuf}/include";
-  OPENSSL_DIR = openssl.dev;
+  env = {
+    PROTOC = "${buildPackages.protobuf}/bin/protoc";
+    PROTOC_INCLUDE = "${protobuf}/include";
+    OPENSSL_DIR = openssl.dev;
 
-  FEDIMINT_BUILD_FORCE_GIT_HASH = "0000000000000000000000000000000000000000";
+    FEDIMINT_BUILD_FORCE_GIT_HASH = "0000000000000000000000000000000000000000";
+  };
 
   # currently broken, will require some upstream fixes
   doCheck = false;
