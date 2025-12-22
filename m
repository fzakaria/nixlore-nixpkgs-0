From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nexusmods-app.updateScript: handle Internet Archive outage for games.json
Date: Mon, 22 Dec 2025 18:35:57 +0000
Message-ID: <473384.patch.4b66f9131036@nixpkgs.nixlore.dev>
In-Reply-To: <473384@nixpkgs.nixlore.dev>
References: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384/commits/4b66f9131036bc4a226a266511581aa17c008f94
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Internet Archive's replay endpoints occasionally return temporary
error pages (redirects to /sry). Detect this in the update script, to
avoid pinning an invalid url & hash.
---
 pkgs/by-name/ne/nexusmods-app/update-games-json.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
index 17e15cc452f8..63a385b130ca 100755
--- a/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
+++ b/pkgs/by-name/ne/nexusmods-app/update-games-json.sh
@@ -34,6 +34,13 @@ cd "$dir"/../../../../
 echo "Fetching games.json Internet Archive URL" >&2
 url=$(curl "${curl_args[@]}")
 
+# If the Internet Archive is having issues, they usually redirect to /sry
+# but return status '200 OK'. Check this to avoid a bad url+hash:
+if [[ "$url" = https://web.archive.org/sry* ]]; then
+    echo "Internet Archive temporarily unavailable (redirected to /sry)" >&2
+    exit 1
+fi
+
 # Use raw replay mode to avoid rewritten links in the JSON content
 url=$(
   sed -E 's|^https://web\.archive\.org/web/([0-9]+)/|https://web.archive.org/web/\1id_/|' \
