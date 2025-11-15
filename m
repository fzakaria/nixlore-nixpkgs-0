From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: add arrow-cpp to passthru.tests
Date: Sat, 15 Nov 2025 15:44:25 +0000
Message-ID: <461963.patch.d40c085d97ab@nixpkgs.nixlore.dev>
In-Reply-To: <461963@nixpkgs.nixlore.dev>
References: <461963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461963/commits/d40c085d97ab36e9f5de69cdc8d4345a9653ebd4
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 0165766f3fa4..4cdad97ce376 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -13,11 +13,11 @@
   zlib,
   version,
   hash,
-  replaceVars,
   versionCheckHook,
 
   # downstream dependencies
   python3,
+  arrow-cpp,
   grpc,
   enableShared ? !stdenv.hostPlatform.isStatic,
 
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       pythonProtobuf = python3.pkgs.protobuf;
+      inherit arrow-cpp;
       inherit grpc;
       version = testers.testVersion { package = protobuf; };
     };
