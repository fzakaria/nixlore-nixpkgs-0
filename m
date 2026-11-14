From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ipinfo: add versionCheckHook
Date: Sat, 14 Nov 2026 15:40:44 +0000
Message-ID: <588240.patch.f22211753672@nixpkgs.nixlore.dev>
In-Reply-To: <588240@nixpkgs.nixlore.dev>
References: <588240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588240/commits/f222117536728d63b136496702fd4ef192035ab9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipinfo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index e5d8abbe339a..366108f405de 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,9 +18,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
   # Tests require network access
   doCheck = false;
 
+  versionCheckProgramArg = [ "version" ];
+
   meta = {
     description = "Command Line Interface for the IPinfo API";
     homepage = "https://github.com/ipinfo/cli";
