From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anytype-heart: fix build
Date: Sat, 07 Nov 2026 06:02:44 +0000
Message-ID: <584296.patch.bf9c139cd351@nixpkgs.nixlore.dev>
In-Reply-To: <584296@nixpkgs.nixlore.dev>
References: <584296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584296/commits/bf9c139cd351e21fc03e3d48e794371110c33d0c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anytype-heart/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 619397594874..6344578d49d9 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -7,6 +7,7 @@
   protoc-gen-js,
   protobuf,
   tantivy-go,
+  zstd,
 }:
 
 let
@@ -47,6 +48,9 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 1;
   proxyVendor = true;
 
+  buildInputs = [ zstd ];
+  env.NIX_LDFLAGS = "-lzstd";
+
   nativeBuildInputs = [
     protoc-gen-grpc-web
     protoc-gen-js
