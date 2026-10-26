From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_114: 11.4.12 -> 11.4.13
Date: Mon, 26 Oct 2026 15:14:01 +0000
Message-ID: <579267.patch.6543de371e7a@nixpkgs.nixlore.dev>
In-Reply-To: <579267@nixpkgs.nixlore.dev>
References: <579267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579267/commits/6543de371e7a70d524b24fa33fef1fdd732236f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://mariadb.com/docs/release-notes/community-server/11.4/11.4.13

(cherry picked from commit 58043a3bd0d5bbf14aec7f945134116c008d8140)
---
 pkgs/servers/sql/mariadb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 347a8f318b0a..5eb677518698 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -52,6 +52,7 @@ let
       libsodium,
       msgpack-cxx,
       zeromq,
+      git,
       withStorageRocks ? true,
       withEmbedded ? false,
       withNuma ? false,
@@ -285,6 +286,7 @@ let
             judy
             libevent
             libxml2
+            git
           ]
           ++ lib.optional withNuma numactl
           ++ lib.optionals stdenv.hostPlatform.isLinux [ linux-pam ]
@@ -404,8 +406,8 @@ self: {
   };
   mariadb_114 = self.callPackage generic {
     # Supported until 2029-05-29
-    version = "11.4.12";
-    hash = "sha256-WreIPbUZv86/3SqsCbxVRKEs4yjznt1G0L8BaQYV72w=";
+    version = "11.4.13";
+    hash = "sha256-G7JUsQbQp8qHHPoY+m4Y1LgKdDD57J0VcexCcaE975Y=";
   };
   mariadb_118 = self.callPackage generic {
     # Supported until 2028-06-04
