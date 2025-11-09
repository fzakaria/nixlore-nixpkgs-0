From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] burpsuite: fix update script to avoid downgrades
Date: Sun, 09 Nov 2025 07:53:58 +0000
Message-ID: <459995.patch.eaf47e2fec99@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/eaf47e2fec99204d522f9a2e51d65ab94625d8f4
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/update.sh | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/update.sh b/pkgs/by-name/bu/burpsuite/update.sh
index 7d0214045c50..4824a5499471 100755
--- a/pkgs/by-name/bu/burpsuite/update.sh
+++ b/pkgs/by-name/bu/burpsuite/update.sh
@@ -4,17 +4,16 @@ set -eu -o pipefail
 
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
 
-curl -s 'https://portswigger.net/burp/releases/data' |
-  jq -r '
-      [[
-        .ResultSet.Results[]
-        | select(
-            (.categories | sort) == (["Professional","Community"] | sort)
-            and .releaseChannels == ["Early Adopter"]
-          )
-      ][0].builds[]
-      | select(.ProductPlatform == "Jar")
-    ]' >latest.json
+curl -s 'https://portswigger.net/burp/releases/data' | jq -r '
+      def verarr: (.Version // "") | split(".") | map(tonumber? // 0);
+      [ .ResultSet.Results[]
+        | select((.categories|sort) == (["Professional","Community"]|sort))
+        | .builds[]
+        | select(.ProductPlatform == "Jar")
+      ] as $all
+      | ($all | max_by( (.Version // "") | split(".") | map(tonumber? // 0) ) | .Version) as $v
+      | $all | map(select(.Version == $v))
+      ' > latest.json
 
 version=$(jq -r '.[0].Version' latest.json)
 
