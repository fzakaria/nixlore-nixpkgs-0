From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] mattermost: tests: use UTF-8 for database charset
Date: Fri, 05 Sep 2025 23:21:36 +0000
Message-ID: <440540.patch.e4408d52e558@nixpkgs.nixlore.dev>
In-Reply-To: <440540@nixpkgs.nixlore.dev>
References: <440540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440540/commits/e4408d52e5581773899dec31e492579c3e68b329
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new test that checks this.

(cherry picked from commit 749675c629bb17deb26e35fe6c7053fe5ed73a55)
---
 pkgs/by-name/ma/mattermost/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index ed6e9125c435..e481066bb0c8 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -336,7 +336,7 @@ mattermost.overrideAttrs (
 
       # Start Postgres.
       export PGDATA="$NIX_BUILD_TOP/.postgres"
-      initdb -U postgres
+      initdb -E UTF8 -U postgres
       mkdir -p "$PGDATA/run"
       cat <<EOF >> "$PGDATA/postgresql.conf"
       unix_socket_directories = '$PGDATA/run'
