From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_openconnect:_9.12-unstable-2025-11-03_=E2=86=92_9.2?= =?utf-8?q?1?=
Date: Tue, 10 Nov 2026 23:54:36 +0000
Message-ID: <586484.patch.5a6595e384dc@nixpkgs.nixlore.dev>
In-Reply-To: <586484@nixpkgs.nixlore.dev>
References: <586484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586484/commits/5a6595e384dcfc01676db212ff61b2edcf4e2dd3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://gitlab.com/openconnect/openconnect/-/compare/0dcdff87db65daf692dc323732831391d595d98d...v9.21
- https://gitlab.com/openconnect/openconnect/-/releases/v9.20
- https://gitlab.com/openconnect/openconnect/-/releases/v9.21
---
 pkgs/by-name/op/openconnect/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openconnect/package.nix b/pkgs/by-name/op/openconnect/package.nix
index ff4056cfc531..88f0568a52b0 100644
--- a/pkgs/by-name/op/openconnect/package.nix
+++ b/pkgs/by-name/op/openconnect/package.nix
@@ -19,15 +19,15 @@
   autoreconfHook,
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
@@ -74,4 +74,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "openconnect";
   };
-}
+})
