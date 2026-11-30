From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobufc: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:10:36 +0000
Message-ID: <595429.patch.87b76168ea04@nixpkgs.nixlore.dev>
In-Reply-To: <595429@nixpkgs.nixlore.dev>
References: <595429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595429/commits/87b76168ea046f2749a89b886400b6119d0c0b4a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pr/protobufc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/protobufc/package.nix b/pkgs/by-name/pr/protobufc/package.nix
index 8e3537d9a224..2865664b85de 100644
--- a/pkgs/by-name/pr/protobufc/package.nix
+++ b/pkgs/by-name/pr/protobufc/package.nix
@@ -7,6 +7,7 @@
   protobuf_33,
   zlib,
   buildPackages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,11 +54,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.PROTOC = lib.getExe buildPackages.protobuf_33;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://github.com/protobuf-c/protobuf-c/";
     description = "C bindings for Google's Protocol Buffers";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ nickcao ];
+    pkgConfigModules = [ "libprotobuf-c" ];
   };
 })
