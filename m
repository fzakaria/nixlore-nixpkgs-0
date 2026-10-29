From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emplace: switch upstream to codeberg
Date: Thu, 29 Oct 2026 03:01:14 +0000
Message-ID: <580356.patch.618c42ba3222@nixpkgs.nixlore.dev>
In-Reply-To: <580356@nixpkgs.nixlore.dev>
References: <580356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580356/commits/618c42ba3222a648e07c5476b66abc0a0f873662
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emplace/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/em/emplace/package.nix b/pkgs/by-name/em/emplace/package.nix
index 9586b020e5db..3fface5a0a80 100644
--- a/pkgs/by-name/em/emplace/package.nix
+++ b/pkgs/by-name/em/emplace/package.nix
@@ -2,15 +2,15 @@
   lib,
   rustPlatform,
   fetchpatch,
-  fetchFromGitHub,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emplace";
   version = "1.6.0";
 
-  src = fetchFromGitHub {
-    owner = "tversteeg";
+  src = fetchFromCodeberg {
+    owner = "fosk";
     repo = "emplace";
     tag = "v${finalAttrs.version}";
     sha256 = "sha256-FZ+lvf5HRSruUdmkm/Hqz0aRa95SjfIa43WQczRCGNg=";
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoPatches = [
     (fetchpatch {
-      url = "https://github.com/tversteeg/emplace/pull/397/commits/fe32ab280234b1fb1a81a22f78bbc8af188b5fa7.patch";
+      url = "https://codeberg.org/fosk/emplace/commit/ea39f5826f6d0501aa3073f620b8a764900d3dc5.patch";
       hash = "sha256-9O0J9cJlXUGdQ9fqWeW8OIFA48qlYxGl+2yHHt3MaMU=";
     })
   ];
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Mirror installed software on multiple machines";
-    homepage = "https://github.com/tversteeg/emplace";
+    homepage = "https://codeberg.org/fosk/emplace";
     license = lib.licenses.agpl3Plus;
     mainProgram = "emplace";
   };
