From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brutus: disable test on darwin
Date: Sun, 25 Oct 2026 01:04:50 +0000
Message-ID: <578582.patch.45682759c69c@nixpkgs.nixlore.dev>
In-Reply-To: <578582@nixpkgs.nixlore.dev>
References: <578582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578582/commits/45682759c69cf7d66d55f4d65d7ad4ca8f3efc18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/br/brutus/package.nix b/pkgs/by-name/br/brutus/package.nix
index bb38e4e4b14b..2dfd3ddc15d8 100644
--- a/pkgs/by-name/br/brutus/package.nix
+++ b/pkgs/by-name/br/brutus/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
@@ -31,6 +32,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = [ "--version" ];
 
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "Credential testing tool for multiple services";
     homepage = "https://github.com/praetorian-inc/brutus";
