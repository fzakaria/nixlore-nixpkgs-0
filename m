From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] uasm: switch to finalAttrs
Date: Mon, 23 Feb 2026 15:07:18 +0000
Message-ID: <493357.patch.3ff5f64e7af1@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/3ff5f64e7af19fd2431a5d0c08bed675aa27f614
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index db7fa7d52860..0aaa745457ff 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -6,14 +6,14 @@
   uasm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation(finalAttrs: {
   pname = "uasm";
   version = "2.57";
 
   src = fetchFromGitHub {
     owner = "Terraspace";
     repo = "uasm";
-    tag = "v${version}r";
+    tag = "v${finalAttrs.version}r";
     hash = "sha256-HaiK2ogE71zwgfhWL7fesMrNZYnh8TV/kE3ZIS0l85w=";
   };
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     install -Dt "$out/bin" -m0755 GccUnixR/uasm
-    install -Dt "$out/share/doc/${pname}" -m0644 {Readme,History}.txt Doc/*
+    install -Dt "$out/share/doc/uasm" -m0644 {Readme,History}.txt Doc/*
 
     runHook postInstall
   '';
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   passthru.tests.version = testers.testVersion {
     package = uasm;
     command = "uasm -h";
-    version = "v${version}";
+    version = "v${finalAttrs.version}";
   };
 
   meta = {
@@ -54,4 +54,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.watcom;
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
