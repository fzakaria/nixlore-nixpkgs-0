From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/37] php.extensions.uv: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:52 +0000
Message-ID: <590531.patch.d0452ea622a0@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/d0452ea622a028999d5e1353247c552efccd1113
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/uv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
index 6df152012adb..65d39e8b890d 100644
--- a/pkgs/development/php-packages/uv/default.nix
+++ b/pkgs/development/php-packages/uv/default.nix
@@ -5,14 +5,14 @@
   libuv,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "uv";
   version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "amphp";
     repo = "ext-uv";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CM81dStUgQpLIb7s6jlWkP3v4WyyxjZ+3EX80tdSPc0=";
   };
 
@@ -25,4 +25,4 @@ buildPecl rec {
     teams = [ lib.teams.php ];
     platforms = lib.platforms.linux;
   };
-}
+})
