From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] installFonts: add fontNameFilter
Date: Sat, 25 Apr 2026 23:24:49 +0000
Message-ID: <513516.patch.0cde79f74abe@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516/commits/0cde79f74abefff8ad1c5eb2115811ba4951d8da
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/installFonts/install-fonts.sh | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/installFonts/install-fonts.sh b/pkgs/by-name/in/installFonts/install-fonts.sh
index 46909fe83c03..f3ab18c9d068 100644
--- a/pkgs/by-name/in/installFonts/install-fonts.sh
+++ b/pkgs/by-name/in/installFonts/install-fonts.sh
@@ -29,7 +29,33 @@ installFont() {
     exit 1
   fi
 
-  find -iname "*.$1" -print0 | xargs -0 -r install -m644 -D -t "$2"
+  local ext="$1"
+  local targetDir="$2"
+  local findExpr=()
+
+  set -f
+  includeFonts=(${includeFonts[@]})
+  excludeFonts=(${excludeFonts[@]})
+  set +f
+
+  if [ ${#includeFonts[@]} -gt 0 ]; then
+
+    findExpr+=( \( )
+    for p in "${includeFonts[@]}"; do
+      findExpr+=( "-name" "$p.$ext" "-o" )
+    done
+    unset 'findExpr[${#findExpr[@]}-1]'
+    findExpr+=( \) )
+  else
+    findExpr+=( -iname "*.$ext" )
+  fi
+
+  for p in "${excludeFonts[@]}"; do
+    findExpr+=( -not -name "$p.$ext" )
+  done
+
+  find . -type f "${findExpr[@]}" -print0 | \
+    xargs -0 -r install -m644 -D -t "$targetDir"
 }
 
 installFonts() {
