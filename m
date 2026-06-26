From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] generate-ld-cache.sh: handle uknown byte order value
Date: Fri, 26 Jun 2026 16:51:56 +0000
Message-ID: <535735.patch.db1e6a1a9ad2@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735/commits/db1e6a1a9ad2df1969e5d61d9c7cd080ff54e814
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Victor Engmark <victor@engmark.name>
---
 .../setup-hooks/generate-ld-cache.sh             | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
index e33f7ecade1d..19cbae265beb 100644
--- a/pkgs/build-support/setup-hooks/generate-ld-cache.sh
+++ b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
@@ -76,11 +76,19 @@ _isELFLoadable() {
     bytes=$(od -A n -N 18 -t u1 "$1" | tr '\n' ' ')
     read -r -a b <<< "$bytes"
     local etype
-    if [ "${b[5]:-0}" -eq 2 ]; then
-        etype=$(( ${b[16]:-0} * 256 + ${b[17]:-0} ))
-    else
+    byte_order="${b[5]:-0}"
+    case "${byte_order}" in
+    1)
         etype=$(( ${b[16]:-0} + ${b[17]:-0} * 256 ))
-    fi
+        ;;
+    2)
+        etype=$(( ${b[16]:-0} * 256 + ${b[17]:-0} ))
+        ;;
+    *)
+        printf "Unknown byte order value: %q\n" "${byte_order}"
+        return 1
+        ;;
+    esac
     [ "$etype" -eq 2 ] || [ "$etype" -eq 3 ]
 }
 
