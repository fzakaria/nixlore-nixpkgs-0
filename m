From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-grpc: 1.5.1 -> 1.6.0
Date: Fri, 28 Nov 2025 05:08:07 +0000
Message-ID: <465835.patch.05813faa0191@nixpkgs.nixlore.dev>
In-Reply-To: <465835@nixpkgs.nixlore.dev>
References: <465835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465835/commits/05813faa0191327f10b28f4809af09275493247b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-go-grpc/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
index ffab717e5540..95069389899e 100644
--- a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
@@ -2,27 +2,32 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  testers,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "protoc-gen-go-grpc";
-  version = "1.5.1";
+  version = "1.6.0";
   modRoot = "cmd/protoc-gen-go-grpc";
 
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc-go";
-    rev = "cmd/protoc-gen-go-grpc/v${version}";
-    hash = "sha256-PAUM0chkZCb4hGDQtCgHF3omPm0jP1sSDolx4EuOwXo=";
+    rev = "cmd/protoc-gen-go-grpc/v${finalAttrs.version}";
+    hash = "sha256-Ay8X7NoS81ubMtFMrvQINhGAFV/Yh75AXh7/Y9lCJDo=";
   };
 
-  vendorHash = "sha256-yn6jo6Ku/bnbSX8FL0B/Uu3Knn59r1arjhsVUkZ0m9g=";
+  vendorHash = "sha256-s26T7pht7YU1LJIM3edtuPb+KVezqG3m+8CxM+l1ty4=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Go language implementation of gRPC. HTTP/2 based RPC";
     homepage = "https://grpc.io/";
@@ -30,4 +35,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "protoc-gen-go-grpc";
   };
-}
+})
