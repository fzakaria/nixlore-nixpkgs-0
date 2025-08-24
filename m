From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mattermost: tests: use UTF-8 for database charset
Date: Sun, 24 Aug 2025 06:24:08 +0000
Message-ID: <436376.patch.749675c629bb@nixpkgs.nixlore.dev>
In-Reply-To: <436376@nixpkgs.nixlore.dev>
References: <436376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436376/commits/749675c629bb17deb26e35fe6c7053fe5ed73a55
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new test that checks this.
---
 pkgs/by-name/ma/mattermost/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index 98e296f74546..85d3003fa8c8 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -337,7 +337,7 @@ mattermost.overrideAttrs (
 
       # Start Postgres.
       export PGDATA="$NIX_BUILD_TOP/.postgres"
-      initdb -U postgres
+      initdb -E UTF8 -U postgres
       mkdir -p "$PGDATA/run"
       cat <<EOF >> "$PGDATA/postgresql.conf"
       unix_socket_directories = '$PGDATA/run'
