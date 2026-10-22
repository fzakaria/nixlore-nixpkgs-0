From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_114: 11.4.12 -> 11.4.13
Date: Thu, 22 Oct 2026 16:50:59 +0000
Message-ID: <577451.patch.58043a3bd0d5@nixpkgs.nixlore.dev>
In-Reply-To: <577451@nixpkgs.nixlore.dev>
References: <577451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577451/commits/58043a3bd0d5bbf14aec7f945134116c008d8140
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://mariadb.com/docs/release-notes/community-server/11.4/11.4.13
---
 pkgs/servers/sql/mariadb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 06cd0aebf988..33a24f016005 100644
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
@@ -298,6 +299,7 @@ let
             judy
             libevent
             libxml2
+            git
           ]
           ++ lib.optional withNuma numactl
           ++ lib.optionals stdenv.hostPlatform.isLinux [ linux-pam ]
@@ -423,8 +425,8 @@ self: {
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
