From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb*: fix build for x86_64-darwin and musl
Date: Sat, 21 Feb 2026 10:20:06 +0000
Message-ID: <492716.patch.7495f3f862be@nixpkgs.nixlore.dev>
In-Reply-To: <492716@nixpkgs.nixlore.dev>
References: <492716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492716/commits/7495f3f862bead9932f012bbcfdf8b0d6a3717f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous change of moving CXXFLAGS into env overwrote the
env variables specified in the "common" attrSet which is the
base for the attrs passed to mkDerivation.
---
 pkgs/servers/sql/mariadb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index ecb8349406a8..4f44473df795 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -365,9 +365,11 @@ let
             rm -r "$out"/OFF
           '';
 
-        env = lib.optionalAttrs stdenv.hostPlatform.isi686 {
-          CXXFLAGS = "-fpermissive";
-        };
+        env =
+          lib.optionalAttrs stdenv.hostPlatform.isi686 {
+            CXXFLAGS = "-fpermissive";
+          }
+          // (common.env or { });
 
         passthru = {
           inherit client;
