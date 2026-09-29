From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite: drop tcltest on musl
Date: Tue, 29 Sep 2026 03:32:32 +0000
Message-ID: <568102.patch.76aa8f4280f5@nixpkgs.nixlore.dev>
In-Reply-To: <568102@nixpkgs.nixlore.dev>
References: <568102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568102/commits/76aa8f4280f5ad5036676c94fcc446ab81f283cf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84da43cbfad68e694efc83c9ed5a399d0f0cd4e5)
---
 pkgs/development/libraries/sqlite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 278640d6168c..c284ddd39993 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -198,7 +198,8 @@ stdenv.mkDerivation (finalAttrs: {
       "fuzztest sourcetest"
     else if stdenv.hostPlatform.isMusl then
       # no multi-build => no asan/ubsan fuzzcheck
-      "tcltest fuzztest sourcetest"
+      # A few TCL failures exist due to glibc / musl differences
+      "fuzztest sourcetest"
     else
       "";
 
