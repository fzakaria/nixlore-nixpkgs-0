From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] oaknut: 1.2.2-unstable-2024-03-01 -> 2.0.3
Date: Thu, 29 Jan 2026 17:50:10 +0000
Message-ID: <485097.patch.b3403eaf4f37@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/b3403eaf4f373974907d831cefa67f3601f47e56
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/oa/oaknut/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oa/oaknut/package.nix b/pkgs/by-name/oa/oaknut/package.nix
index 06985384b415..cb8d5305101b 100644
--- a/pkgs/by-name/oa/oaknut/package.nix
+++ b/pkgs/by-name/oa/oaknut/package.nix
@@ -5,15 +5,15 @@
   cmake,
   ninja,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "oaknut";
-  version = "1.2.2-unstable-2024-03-01";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
-    owner = "merryhime";
+    owner = "eden-emulator";
     repo = "oaknut";
-    rev = "94c726ce0338b054eb8cb5ea91de8fe6c19f4392";
-    hash = "sha256-IhP/110NGN42/FvpGIEm9MgsSiPYdtD8kNxL0cAWbqM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NWJMottKMiG6Rk2/ACNtBiYfWDsCeSGznPTqVO809P0=";
   };
 
   nativeBuildInputs = [
@@ -23,9 +23,9 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Header-only library that allows one to dynamically assemble code in-memory at runtime";
-    homepage = "https://github.com/merryhime/oaknut";
+    homepage = "https://github.com/eden-emulator/oaknut";
     maintainers = with lib.maintainers; [ marcin-serwin ];
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
