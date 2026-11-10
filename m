From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] river-channel: update zig build
Date: Tue, 10 Nov 2026 00:24:33 +0000
Message-ID: <585802.patch.c851103aa0d8@nixpkgs.nixlore.dev>
In-Reply-To: <585802@nixpkgs.nixlore.dev>
References: <585802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585802/commits/c851103aa0d8e189da3f5c8d1139febaeed1ad9d
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 1ad3cb6eb6af..18523e56ca31 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
-  zig,
+  fetchFromCodeberg,
+  zig_0_17,
   pkg-config,
   wayland-scanner,
   wayland-protocols,
@@ -12,18 +12,20 @@
   nix-update-script,
 }:
 
+let
+  zig = zig_0_17;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
   version = "0.5.2";
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
-    hash = "sha256-7okWgYaxybijX9/Ll0JGF12B8YiuQaUT8jNdUTa7tXM=";
+    hash = "sha256-4OhtFcveAYuolOedTWetDDHffaFPmLsPieBWyUE5nvw=";
   };
 
   nativeBuildInputs = [
@@ -42,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-2ZvhTuV8Xakofc4mRiVsrPRXjVFykjZW8KkxZJK6wsA=";
+    hash = "sha256-bKADg3LwI3ehAyIGRX6vw9dutOXXmrDQ0NkDotI6eZw=";
   };
 
   postConfigure = ''
