From: "Albin" <albin@mullvad.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: fix macos builds
Date: Mon, 06 Oct 2025 13:24:55 +0000
Message-ID: <449139.patch.d1347dcea1f4@nixpkgs.nixlore.dev>
In-Reply-To: <449139@nixpkgs.nixlore.dev>
References: <449139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449139/commits/d1347dcea1f4ff75a49e6b044dc08fd9104c8559
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix macos builds of protoc-gen-grpc-java by only using
autoPatchelfHook on linux systems.

(cherry picked from commit 50695cb5e6356f9b3fcd70aa6ac5398444d29e3d)
---
 pkgs/by-name/pr/protoc-gen-grpc-java/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
index 277a914bfc7b..33df8e3059ad 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
@@ -45,9 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
-  nativeBuildInputs = [
+  nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]) ++ [
     makeWrapper
-    autoPatchelfHook
   ];
   buildInputs = [ stdenv.cc.cc ];
 
