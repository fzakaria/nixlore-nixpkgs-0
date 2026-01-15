From: =?utf-8?q?Jean-Fran=C3=A7ois_Dessureault?= <6100619+JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openconnect: 9.12-unstable-2025-11-03 -> 9.21
Date: Thu, 15 Jan 2026 13:39:51 +0000
Message-ID: <480375.patch.96c07052c070@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375/commits/96c07052c070564763d8db680af9da245ec49b47
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openconnect/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openconnect/package.nix b/pkgs/by-name/op/openconnect/package.nix
index 0978124a5dbe..ac1ccc97c31d 100644
--- a/pkgs/by-name/op/openconnect/package.nix
+++ b/pkgs/by-name/op/openconnect/package.nix
@@ -20,15 +20,15 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openconnect";
-  version = "9.12-unstable-2025-11-03";
+  version = "9.21";
 
   src = fetchFromGitLab {
     owner = "openconnect";
     repo = "openconnect";
-    rev = "0dcdff87db65daf692dc323732831391d595d98d";
-    hash = "sha256-AvowUEDkXvR+QkhJbZU759fZjIqj/mO8HjP2Ka3lH1U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jtd4cIR6BWSQPmLm8UOvlEcC1g6QlMgFw/aM7cokOCw=";
   };
 
   outputs = [
@@ -77,4 +77,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "openconnect";
   };
-}
+})
