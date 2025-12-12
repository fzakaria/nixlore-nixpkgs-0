From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eclipse: fix update script to fail on prefetch failures
Date: Fri, 12 Dec 2025 00:59:39 +0000
Message-ID: <470029.patch.91957ae4ac75@nixpkgs.nixlore.dev>
In-Reply-To: <470029@nixpkgs.nixlore.dev>
References: <470029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470029/commits/91957ae4ac756904e634b653ab828b8ec419bdfa
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/update.sh | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
index 8d58ee6ad47c..92a7814a1307 100755
--- a/pkgs/applications/editors/eclipse/update.sh
+++ b/pkgs/applications/editors/eclipse/update.sh
@@ -58,8 +58,19 @@ for id in $(cat $ECLIPSES_JSON | jq -r '.eclipses | keys | .[]'); do
             url="https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/technology/epp/downloads/release/${year}-${month}/R/eclipse-${id}-${year}-${month}-R-linux-gtk-${arch}.tar.gz";
         fi
 
-        echo "prefetching ${id} ${arch}";
-        h=$(nix store prefetch-file --json "$url" | jq -r .hash);
+        # sometimes a mirror is down; retrying a few times should eventually get us redirected to a working mirror
+        for try in $(seq 1 5); do
+            echo "prefetching ${id} ${arch} (try ${try})";
+            h=$(nix store prefetch-file --json "$url" | jq -r .hash);
+
+            if [ "$h" != "" ]; then break; fi
+        done
+
+        if [ "$h" == "" ]; then
+            echo "unable to prefetch and hash ${id} for ${arch} from ${url}";
+            echo "see above output for errors";
+            exit 1;
+        fi
 
         t=$(mktemp);
         cat $ECLIPSES_JSON | jq -r ".eclipses.${id}.hashes.${arch} = \"${h}\"" > $t;
