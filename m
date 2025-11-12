From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] grpc-health-probe: Use finalAttrs
Date: Wed, 12 Nov 2025 21:48:42 +0000
Message-ID: <461058.patch.e4bbb49db914@nixpkgs.nixlore.dev>
In-Reply-To: <461058@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058/commits/e4bbb49db914b96ad6d38fca1d7fe636c9d4ed31
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index 70802d27b2bb..fe1d47090716 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "grpc-health-probe";
   version = "0.4.42";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-health-probe";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-/7Xxti2QOClWRo6EwHRb369+x/NeT6LHhDDyIJSHv00=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
 
   ldflags = [
     "-w"
-    "-X main.versionTag=${version}"
+    "-X main.versionTag=${finalAttrs.version}"
   ];
 
   vendorHash = "sha256-9NDSkfHUa6xfLByjtuDMir2UM5flaKhD6jZDa71D+0w=";
@@ -35,9 +35,9 @@ buildGoModule rec {
   meta = with lib; {
     description = "command-line tool to perform health-checks for gRPC applications";
     homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
-    changelog = "https://github.com/grpc-ecosystem/grpc-health-probe/releases/tag/v${version}";
+    changelog = "https://github.com/grpc-ecosystem/grpc-health-probe/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ jpds ];
     mainProgram = "grpc-health-probe";
   };
-}
+})
