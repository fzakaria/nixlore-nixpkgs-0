From: "Albin" <albin@mullvad.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: fix macos builds
Date: Mon, 06 Oct 2025 12:26:43 +0000
Message-ID: <449117.patch.50695cb5e635@nixpkgs.nixlore.dev>
In-Reply-To: <449117@nixpkgs.nixlore.dev>
References: <449117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449117/commits/50695cb5e6356f9b3fcd70aa6ac5398444d29e3d
X-GitHub-Login: albin-mullvad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix macos builds of protoc-gen-grpc-java by only using
autoPatchelfHook on linux systems.
---
 pkgs/by-name/pr/protoc-gen-grpc-java/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
index 5d2dbdf68d18..a988d9bcc4e0 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
@@ -46,9 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
-  nativeBuildInputs = [
+  nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]) ++ [
     makeWrapper
-    autoPatchelfHook
   ];
   buildInputs = [ stdenv.cc.cc ];
 
