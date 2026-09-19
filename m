From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: Show the server version in the web UI
Date: Sat, 19 Sep 2026 20:31:57 +0000
Message-ID: <565043.patch.46ef36cca8d3@nixpkgs.nixlore.dev>
In-Reply-To: <565043@nixpkgs.nixlore.dev>
References: <565043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565043/commits/46ef36cca8d34fa8d198b557c128e2b67ad5f4ca
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The web server uses the SERVER_VERSION environment variable to determine
its version. The helper scripts in this package used to set the RELEASE
environment variable, but I couldn't find any usage of that variable in
Karakeep, so I removed it and replaced it with SERVER_VERSION.

On the web UI, the server version is shown in two places: at the bottom
of the sidebar, and on the Admin Settings page.
---
 pkgs/by-name/ka/karakeep/helpers/start-web     | 2 +-
 pkgs/by-name/ka/karakeep/helpers/start-workers | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/helpers/start-web b/pkgs/by-name/ka/karakeep/helpers/start-web
index d7d438737ee1..81156e31a228 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-web
+++ b/pkgs/by-name/ka/karakeep/helpers/start-web
@@ -3,7 +3,7 @@ set -eu -o pipefail
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
-export RELEASE=@VERSION@
+export SERVER_VERSION=@VERSION@
 export NODE_ENV=production
 
 exec @NODEJS@/bin/node  \
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-workers b/pkgs/by-name/ka/karakeep/helpers/start-workers
index 72c0f169d5e8..266174f1c7aa 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-workers
+++ b/pkgs/by-name/ka/karakeep/helpers/start-workers
@@ -3,7 +3,7 @@ set -eu -o pipefail
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
-export RELEASE=@VERSION@
+export SERVER_VERSION=@VERSION@
 export NODE_ENV=production
 export NODE_PATH="@KARAKEEP_LIB_PATH@"/apps/workers
 
