From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] supercollider: add compiler optimization flag
Date: Tue, 09 Jun 2026 16:40:55 +0000
Message-ID: <530004.patch.1408a20fa604@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004/commits/1408a20fa6041512f89ae9a5061da73056cca016
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a compiler optimization flag to the SuperCollider build, since it
is not enabled by default and allows for optimizations on all platforms.
---
 pkgs/development/interpreters/supercollider/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index f7689a7b25a5..bb01a4393c25 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DSC_WII=OFF"
+    "-DCMAKE_BUILD_TYPE=Release"
     "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
     (lib.cmakeBool "SC_USE_QTWEBENGINE" true)
   ];
