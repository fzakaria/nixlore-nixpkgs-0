From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] go-camo: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:23 +0000
Message-ID: <557134.patch.92f61f01aba8@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/92f61f01aba8412b873c0f1603a393501723f1bf
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go-camo appears to build fine with this unpinned. originally pinned in
6d5d7154e094ffc018ac3249178d59ea8584778f.
---
 pkgs/by-name/go/go-camo/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index f16590e6e2ac..c0fba6954fd8 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   nixosTests,
   scdoc,
 }:
 
-buildGo125Module rec {
+buildGoModule rec {
   pname = "go-camo";
   version = "2.7.5";
 
@@ -20,6 +20,8 @@ buildGo125Module rec {
 
   vendorHash = "sha256-Fl+amgzolwcuz+eVQzD6mfBdMNzUm6UCwf9BbAt+85U=";
 
+  __darwinAllowLocalNetworking = true;
+
   nativeBuildInputs = [
     installShellFiles
     scdoc
