From: "voidhartt" <voidhartt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixpeek: fix formatting and enable structured attrs
Date: Sat, 30 May 2026 09:05:35 +0000
Message-ID: <525885.patch.b8a77a539b7e@nixpkgs.nixlore.dev>
In-Reply-To: <525885@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885/commits/b8a77a539b7e206dd8cf8836244a8974a9af654a
X-GitHub-Login: voidhartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpeek/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixpeek/package.nix b/pkgs/by-name/ni/nixpeek/package.nix
index ab16df90e3e5..a5b8ca2e937b 100644
--- a/pkgs/by-name/ni/nixpeek/package.nix
+++ b/pkgs/by-name/ni/nixpeek/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "nixpeek";
   version = "0.1.0";
 
@@ -16,6 +17,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-ecodI5ImNp1bkpNcUDKnKK/uUzJwOQ+u2lTz6eq7kM4=";
 
+  __structuredAttrs = true;
+
   subPackages = [ "cmd/nixpeek" ];
 
   ldflags = [
