From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-rpxy: 0.13.2 -> 0.14.0, adopt
Date: Tue, 08 Sep 2026 17:07:55 +0000
Message-ID: <561329.patch.6fe4db8013e8@nixpkgs.nixlore.dev>
In-Reply-To: <561329@nixpkgs.nixlore.dev>
References: <561329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561329/commits/6fe4db8013e8a9dea5b9f43e37869d56526614cd
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-rpxy/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-rpxy/package.nix b/pkgs/by-name/ru/rust-rpxy/package.nix
index 78b9ce583b12..a268c146cff9 100644
--- a/pkgs/by-name/ru/rust-rpxy/package.nix
+++ b/pkgs/by-name/ru/rust-rpxy/package.nix
@@ -2,20 +2,27 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  cacert,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-rpxy";
-  version = "0.13.2";
+  version = "0.14.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "junkurihara";
     repo = "rust-rpxy";
     tag = finalAttrs.version;
-    hash = "sha256-fdpr6HWMuMT0nXj7V5JQbiLVOGoWaTsX1OI+yCEErDA=";
+    hash = "sha256-yXcC5c0OfsJrn4zMubNNo9OxEH9Sg6MEhvPVRNgPlSM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-WsK7eQffO+Ehx6H2Jj99XWON1Wc3Ud5Yaq1Nyz/oeSY=";
+  nativeBuildInputs = [
+    cacert
+  ];
+
+  cargoHash = "sha256-sehnZSQnlb1yd8A7iE/D5kuGX45QeIB2jcndpIt2Nzg=";
 
   meta = {
     description = "Http reverse proxy serving multiple domain names and terminating TLS for http/1.1, 2 and 3, written in Rust";
@@ -25,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
+      kybe236
       jpteb
     ];
     mainProgram = "rpxy";
