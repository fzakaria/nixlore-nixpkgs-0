From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicati: improve update script
Date: Thu, 05 Feb 2026 11:39:04 +0000
Message-ID: <487207.patch.87a04334aeb0@nixpkgs.nixlore.dev>
In-Reply-To: <487207@nixpkgs.nixlore.dev>
References: <487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487207/commits/87a04334aeb0c27cc920b056773c9b76028e648b
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/update.sh | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
index 99540f90487b..663b40c08634 100755
--- a/pkgs/by-name/du/duplicati/update.sh
+++ b/pkgs/by-name/du/duplicati/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-prefetch-github
+#!nix-shell -i bash -p curl jq nix-prefetch-github prefetch-npm-deps
 
 set -euo pipefail
 
@@ -25,8 +25,9 @@ DATE=$(echo "$TAG" | cut -d_ -f3)
 HASH=$(nix-prefetch-github $OWNNER $REPO --rev "$TAG" |
   jq -r '.hash')
 
-curl -sL "https://raw.githubusercontent.com/$OWNNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json" \
-  -o "$TMP/package.json"
+curl -sL \
+  -o "$TMP/package.json" \
+  "https://raw.githubusercontent.com/$OWNNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json"
 
 NGCLIENT_VERSION=$(
   jq -r '.dependencies["@duplicati/ngclient"]' \
@@ -34,14 +35,21 @@ NGCLIENT_VERSION=$(
     sed 's/^[^0-9]*//'
 )
 
-git clone --no-tags https://github.com/duplicati/ngclient.git "$TMP/ngclient"
-NGCLIENT_REV=$(cd "$TMP/ngclient" && git log --format="%H %s" | grep "$NGCLIENT_VERSION" | awk '{print $1}')
+NGCLIENT_REV=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
+  -s "https://api.github.com/search/commits?q=repo:duplicati/ngclient+$NGCLIENT_VERSION" |
+  jq -r '.items[0].sha')
 
 NGCLIENT_HASH=$(
   nix-prefetch-github $OWNNER ngclient --rev "$NGCLIENT_REV" |
     jq -r .hash
 )
 
+curl -sL \
+  -o "$TMP/package-lock.json" \
+  "https://raw.githubusercontent.com/$OWNNER/ngclient/$NGCLIENT_REV/package-lock.json"
+
+NGCLIENT_NPM_DEPS_HASH="$(prefetch-npm-deps "$TMP"/package-lock.json)"
+
 echo "version=$VERSION"
 echo "channel=$CHANNEL"
 echo "date=$DATE"
@@ -49,11 +57,13 @@ echo "date=$DATE"
 echo "ngclientVersion=$NGCLIENT_VERSION"
 echo "ngclientRev=$NGCLIENT_REV"
 echo "ngclientHash=$NGCLIENT_HASH"
+echo "npmDepsHash=$NGCLIENT_NPM_DEPS_HASH"
 
 sed -i \
   -e "/ngclientVersion = /c\  ngclientVersion = \"$NGCLIENT_VERSION\";" \
   -e "/ngclientRev = /c\  ngclientRev = \"$NGCLIENT_REV\";" \
   -e "/ngclientHash = /c\  ngclientHash = \"$NGCLIENT_HASH\";" \
+  -e "/npmDepsHash = /c\    npmDepsHash = \"$NGCLIENT_NPM_DEPS_HASH\";" \
   -e "/version = \"/c\  version = \"$VERSION\";" \
   -e "/channel = \"/c\  channel = \"$CHANNEL\";" \
   -e "/buildDate = \"/c\  buildDate = \"$DATE\";" \
