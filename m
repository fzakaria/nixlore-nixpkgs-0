From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] listmonk: refactor make it easier to override
Date: Thu, 24 Jul 2025 14:17:12 +0000
Message-ID: <428070.patch.6b18576c70ca@nixpkgs.nixlore.dev>
In-Reply-To: <428070@nixpkgs.nixlore.dev>
References: <428070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428070/commits/6b18576c70caebeb1b5aa2602bf22ac0622a973c
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fixed point derivation.
---
 pkgs/by-name/li/listmonk/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index 4feb68fd142c..f36ff82c309b 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -7,14 +7,14 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "listmonk";
   version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "knadh";
     repo = "listmonk";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-eNX+2ens+mz2V8ZBHtFFHDVbi64AAiiREElMjh67Dd8=";
   };
 
@@ -27,7 +27,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -43,7 +43,7 @@ buildGoModule rec {
         "queries.sql"
         "static/public:/public"
         "static/email-templates"
-        "${passthru.frontend}:/admin"
+        "${finalAttrs.passthru.frontend}:/admin"
         "i18n:/i18n"
       ];
     in
@@ -53,7 +53,7 @@ buildGoModule rec {
     '';
 
   passthru = {
-    frontend = callPackage ./frontend.nix { inherit meta version src; };
+    frontend = callPackage ./frontend.nix { inherit (finalAttrs) meta version src; };
     tests = { inherit (nixosTests) listmonk; };
   };
 
@@ -61,8 +61,8 @@ buildGoModule rec {
     description = "High performance, self-hosted, newsletter and mailing list manager with a modern dashboard";
     mainProgram = "listmonk";
     homepage = "https://github.com/knadh/listmonk";
-    changelog = "https://github.com/knadh/listmonk/releases/tag/v${version}";
+    changelog = "https://github.com/knadh/listmonk/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ raitobezarius ];
     license = lib.licenses.agpl3Only;
   };
-}
+})
