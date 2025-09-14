From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] mariadb: msgpack -> msgpack-cxx
Date: Sun, 14 Sep 2025 21:48:58 +0000
Message-ID: <443007.patch.e876f9594cad@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/e876f9594cad1668207e1dd968af247aa349dae3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index e700f8312f03..79323b774f86 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -50,7 +50,7 @@ let
       withStorageMroonga ? true,
       kytea,
       libsodium,
-      msgpack,
+      msgpack-cxx,
       zeromq,
       withStorageRocks ? true,
       withEmbedded ? false,
@@ -283,7 +283,7 @@ let
           ++ lib.optionals withStorageMroonga [
             kytea
             libsodium
-            msgpack
+            msgpack-cxx
             zeromq
           ]
           ++ lib.optionals (lib.versionAtLeast common.version "10.11") [ fmt ];
