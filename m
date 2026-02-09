From: "xzfc" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] collabora-online: accept version in the update script
Date: Mon, 09 Feb 2026 10:42:07 +0000
Message-ID: <488690.patch.1855b798c288@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/1855b798c288585807eaf6cb3482a34853df8844
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5123207f3f167b9dfc3d8c94af9019ea2934fbf)
---
 pkgs/by-name/co/collabora-online/update.sh | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/collabora-online/update.sh b/pkgs/by-name/co/collabora-online/update.sh
index 4fb4eb12deb2..33b08efe7f4b 100755
--- a/pkgs/by-name/co/collabora-online/update.sh
+++ b/pkgs/by-name/co/collabora-online/update.sh
@@ -9,12 +9,16 @@ cd "$PACKAGE_DIR/.."
 while ! test -f default.nix; do cd .. ; done
 NIXPKGS_DIR="$PWD"
 
-new_version="$(
-  list-git-tags --url=https://github.com/CollaboraOnline/online \
-  | grep --perl-regex --only-matching '^cp-\K[0-9.-]+$' \
-  | sort --version-sort \
-  | tail -n1
-)"
+if [ "$1" ]; then
+  new_version=$1
+else
+  new_version="$(
+    list-git-tags --url=https://github.com/CollaboraOnline/online \
+    | grep --perl-regex --only-matching '^cp-\K[0-9.-]+$' \
+    | sort --version-sort \
+    | tail -n1
+  )"
+fi
 
 cd "$NIXPKGS_DIR"
 update-source-version collabora-online "$new_version"
